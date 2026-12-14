class PushEvent {
  const PushEvent({required this.type, required this.jobId});

  static const String jobUpdated = 'JOB_UPDATED';
  static const String messageNew = 'MESSAGE_NEW';

  final String type;
  final String jobId;

  static PushEvent? fromData(Map<String, dynamic> data) {
    final type = data['type'] as String?;
    final jobId = data['jobId'] as String?;

    if (type == null || jobId == null) {
      return null;
    }

    return PushEvent(type: type, jobId: jobId);
  }
}
