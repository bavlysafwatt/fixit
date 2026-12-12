import 'package:equatable/equatable.dart';

import '../../../../core/error/exceptions.dart';
import '../../domain/entities/job.dart';

enum HomeStatus { initial, loading, loaded, failure, loadingMore }

class HomeState extends Equatable {
  const HomeState({
    this.status = HomeStatus.initial,
    this.jobs = const [],
    this.statusFilter,
    this.hasMore = false,
    this.page = 1,
    this.error,
  });

  final HomeStatus status;
  final List<Job> jobs;
  final String? statusFilter;
  final bool hasMore;
  final int page;
  final GenericException? error;

  @override
  List<Object?> get props => [status, jobs, statusFilter, hasMore, page, error];
}
