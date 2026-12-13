import 'package:equatable/equatable.dart';

class JobMessage extends Equatable {
  const JobMessage({
    required this.id,
    required this.jobId,
    required this.senderId,
    required this.text,
    required this.clientMessageId,
    this.createdAt,
  });

  final String id;
  final String jobId;
  final String senderId;
  final String text;
  final String clientMessageId;
  final DateTime? createdAt;

  @override
  List<Object?> get props => [id, jobId, senderId, text, clientMessageId, createdAt];
}
