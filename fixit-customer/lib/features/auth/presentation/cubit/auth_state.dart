import 'package:equatable/equatable.dart';

import '../../../../core/error/exceptions.dart';
import '../../domain/entities/user.dart';

enum AuthFormStatus { initial, loading, success, failure }

class AuthState extends Equatable {
  const AuthState({
    this.status = AuthFormStatus.initial,
    this.user,
    this.error,
  });

  final AuthFormStatus status;
  final User? user;
  final GenericException? error;

  AuthState copyWith({
    AuthFormStatus? status,
    User? user,
    GenericException? error,
  }) {
    return AuthState(
      status: status ?? this.status,
      user: user ?? this.user,
      error: error,
    );
  }

  @override
  List<Object?> get props => [status, user, error];
}
