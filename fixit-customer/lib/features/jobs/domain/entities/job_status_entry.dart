import 'package:equatable/equatable.dart';

class JobStatusEntry extends Equatable {
  const JobStatusEntry({
    required this.status,
    required this.changedAt,
  });

  final String status;
  final DateTime? changedAt;

  @override
  List<Object?> get props => [status, changedAt];
}
