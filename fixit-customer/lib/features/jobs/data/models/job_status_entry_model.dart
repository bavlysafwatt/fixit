import '../../domain/entities/job_status_entry.dart';

class JobStatusEntryModel {
  const JobStatusEntryModel({required this.status, this.changedAt});

  final String status;
  final DateTime? changedAt;

  factory JobStatusEntryModel.fromJson(Map<String, dynamic> json) {
    return JobStatusEntryModel(
      status: json['status'] as String? ?? '',
      changedAt: DateTime.tryParse(json['changedAt'] as String? ?? ''),
    );
  }

  JobStatusEntry toEntity() => JobStatusEntry(status: status, changedAt: changedAt);
}
