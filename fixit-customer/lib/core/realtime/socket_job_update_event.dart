class SocketJobUpdateEvent {
  const SocketJobUpdateEvent({required this.jobId, required this.status});

  final String jobId;
  final String status;

  factory SocketJobUpdateEvent.fromMap(Map<String, dynamic> map) {
    return SocketJobUpdateEvent(
      jobId: map['jobId'] as String? ?? '',
      status: map['status'] as String? ?? '',
    );
  }
}
