class SocketMessageEvent {
  const SocketMessageEvent({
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

  factory SocketMessageEvent.fromMap(Map<String, dynamic> map) {
    return SocketMessageEvent(
      id: map['id'] as String? ?? '',
      jobId: map['jobId'] as String? ?? '',
      senderId: map['senderId'] as String? ?? '',
      text: map['text'] as String? ?? '',
      clientMessageId: map['clientMessageId'] as String? ?? '',
      createdAt: DateTime.tryParse(map['createdAt'] as String? ?? ''),
    );
  }
}
