import '../../domain/entities/job_message.dart';

class JobMessageModel {
  const JobMessageModel({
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

  factory JobMessageModel.fromJson(Map<String, dynamic> json) {
    return JobMessageModel(
      id: json['id'] as String? ?? '',
      jobId: json['jobId'] as String? ?? '',
      senderId: json['senderId'] as String? ?? '',
      text: json['text'] as String? ?? '',
      clientMessageId: json['clientMessageId'] as String? ?? '',
      createdAt: DateTime.tryParse(json['createdAt'] as String? ?? ''),
    );
  }

  JobMessage toEntity() {
    return JobMessage(
      id: id,
      jobId: jobId,
      senderId: senderId,
      text: text,
      clientMessageId: clientMessageId,
      createdAt: createdAt,
    );
  }
}
