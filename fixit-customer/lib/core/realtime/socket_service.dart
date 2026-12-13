import 'dart:async';

import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:material_ui/material_ui.dart';
import 'package:socket_io_client/socket_io_client.dart' as io;

import '../api/token_refresher.dart';
import 'socket_job_update_event.dart';
import 'socket_message_event.dart';

class SocketService {
  SocketService(this._tokenRefresher);

  static const int _maxAuthRetries = 2;

  final TokenRefresher _tokenRefresher;

  io.Socket? _socket;
  String? _joinedJobId;
  int _generation = 0;
  int _authRetries = 0;
  bool _hasConnectedBefore = false;
  bool _reconnecting = false;

  final StreamController<SocketMessageEvent> _messageController =
      StreamController<SocketMessageEvent>.broadcast();
  final StreamController<SocketJobUpdateEvent> _jobUpdateController =
      StreamController<SocketJobUpdateEvent>.broadcast();
  final StreamController<void> _reconnectController =
      StreamController<void>.broadcast();

  Stream<SocketMessageEvent> get messageStream => _messageController.stream;

  Stream<SocketJobUpdateEvent> get jobUpdateStream => _jobUpdateController.stream;

  /// Emits after any reconnection (automatic or manual) so screens can reload.
  Stream<void> get reconnectStream => _reconnectController.stream;

  bool get isConnected => _socket?.connected ?? false;

  Future<void> connect() async {
    if (_socket != null && _socket!.connected) {
      return;
    }

    final token = await _tokenRefresher.ensureValidAccessToken();
    if (token == null || token.isEmpty) {
      return;
    }

    _openSocket(token);
  }

  void _openSocket(String token) {
    final baseUrl = dotenv.get(
      'API_BASE_URL',
      fallback: 'http://localhost:3000/api/v1',
    );
    // The socket server lives at the origin, not under /api/v1.
    final origin = Uri.parse(baseUrl).origin;

    // Bump first so late events from the old socket are ignored.
    final generation = ++_generation;
    _disposeSocket();

    // The socket package can throw internally when the server closes the
    // connection; the zone keeps that from surfacing as an unhandled error.
    final socket = runZonedGuarded<io.Socket?>(
      () => io.io(
        origin,
        io.OptionBuilder()
            .setTransports(['websocket'])
            .setAuth({'token': token})
            // Never reuse a cached Manager: after a server disconnect it is
            // destroyed, and reusing it keeps the old handshake/auth state.
            .enableForceNew()
            .enableReconnection()
            .build(),
      ),
      (error, stackTrace) => debugPrint('Socket zone error (ignored): $error'),
    );

    if (socket == null) {
      return;
    }

    _socket = socket;

    _socket!.onConnect((_) {
      if (generation != _generation) return;

      _authRetries = 0;
      debugPrint('Socket connected');
      _joinCurrentJob();

      if (_hasConnectedBefore) {
        _reconnectController.add(null);
      }
      _hasConnectedBefore = true;
    });

    _socket!.onDisconnect((reason) {
      if (generation != _generation) return;
      _onDisconnect(reason);
    });

    _socket!.onConnectError((error) {
      if (generation != _generation) return;
      _onConnectError(error);
    });

    _socket!.onReconnect((_) {
      if (generation != _generation) return;
      _joinCurrentJob();
    });

    _socket!.on('message:new', (data) {
      if (generation != _generation) return;
      if (data is Map) {
        _messageController.add(
          SocketMessageEvent.fromMap(Map<String, dynamic>.from(data)),
        );
      }
    });

    _socket!.on('job:updated', (data) {
      if (generation != _generation) return;
      if (data is Map) {
        _jobUpdateController.add(
          SocketJobUpdateEvent.fromMap(Map<String, dynamic>.from(data)),
        );
      }
    });
  }

  /// The server closes sockets at token expiry. Socket.IO does not reconnect
  /// after a server-initiated disconnect, so force a fresh token and reopen.
  Future<void> _onDisconnect(dynamic reason) async {
    debugPrint('Socket disconnected: $reason');

    if (reason != 'io server disconnect' || _reconnecting) {
      return;
    }

    _reconnecting = true;
    try {
      // Force a refresh: the server rejected this token, even if it still
      // looks valid locally (clock skew).
      final token = await _tokenRefresher.refresh();
      if (token == null) {
        return;
      }

      _openSocket(token);
    } finally {
      _reconnecting = false;
    }
  }

  Future<void> _onConnectError(dynamic error) async {
    debugPrint('Socket connect error: $error');

    if (!error.toString().contains('UNAUTHORIZED') ||
        _authRetries >= _maxAuthRetries) {
      return;
    }

    _authRetries++;

    final token = await _tokenRefresher.refresh();
    if (token == null) {
      return;
    }

    _openSocket(token);
  }

  Future<void> joinJob(String jobId) async {
    await connect();
    _joinedJobId = jobId;
    _joinCurrentJob();
  }

  void _joinCurrentJob() {
    final jobId = _joinedJobId;
    if (jobId == null) {
      return;
    }

    _socket?.emitWithAck('job:join', {'jobId': jobId}, ack: (data) {
      debugPrint('job:join ack: $data');
    });
  }

  void leaveJob() {
    _joinedJobId = null;
  }

  void disconnect() {
    _joinedJobId = null;
    _hasConnectedBefore = false;
    _authRetries = 0;
    _generation++;
    _disposeSocket();
  }

  void _disposeSocket() {
    final socket = _socket;
    _socket = null;

    if (socket == null) {
      return;
    }

    try {
      socket.dispose();
    } catch (error) {
      debugPrint('Socket dispose error (ignored): $error');
    }
  }
}
