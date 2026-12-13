import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/realtime/socket_job_update_event.dart';
import '../../../../core/realtime/socket_service.dart';
import '../../domain/usecases/cancel_job_usecase.dart';
import '../../domain/usecases/get_job_usecase.dart';
import '../../domain/usecases/review_job_usecase.dart';
import 'job_detail_state.dart';

class JobDetailCubit extends Cubit<JobDetailState> {
  JobDetailCubit(
    this._getJob,
    this._cancelJob,
    this._reviewJob,
    this._socketService,
  ) : super(const JobDetailState());

  final GetJobUseCase _getJob;
  final CancelJobUseCase _cancelJob;
  final ReviewJobUseCase _reviewJob;
  final SocketService _socketService;

  StreamSubscription<SocketJobUpdateEvent>? _jobUpdateSubscription;
  StreamSubscription<void>? _reconnectSubscription;
  String? _jobId;

  Future<void> load(String jobId) async {
    _jobId = jobId;

    _jobUpdateSubscription ??= _socketService.jobUpdateStream.listen((event) {
      if (event.jobId == _jobId) {
        _reload(jobId);
      }
    });

    _reconnectSubscription ??= _socketService.reconnectStream.listen((_) {
      final currentJobId = _jobId;
      if (currentJobId != null) {
        _reload(currentJobId);
      }
    });

    await _socketService.connect();

    emit(const JobDetailState(status: JobDetailStatus.loading));
    await _reload(jobId);
  }

  Future<void> _reload(String jobId) async {
    final result = await _getJob(jobId);

    if (isClosed) {
      return;
    }

    result.fold(
      (exception) => emit(
        JobDetailState(
          status: JobDetailStatus.failure,
          job: state.job,
          error: exception,
        ),
      ),
      (job) => emit(JobDetailState(status: JobDetailStatus.loaded, job: job)),
    );
  }

  Future<void> cancel() async {
    final job = state.job;
    if (job == null) {
      return;
    }

    emit(JobDetailState(status: JobDetailStatus.cancelling, job: job));

    final result = await _cancelJob(job.id);

    result.fold(
      (exception) => emit(
        JobDetailState(status: JobDetailStatus.failure, job: job, error: exception),
      ),
      (updated) => emit(JobDetailState(status: JobDetailStatus.cancelled, job: updated)),
    );
  }

  Future<void> review({required int rating, String? comment}) async {
    final job = state.job;
    if (job == null) {
      return;
    }

    emit(JobDetailState(status: JobDetailStatus.reviewing, job: job));

    final result = await _reviewJob(
      ReviewJobParams(jobId: job.id, rating: rating, comment: comment),
    );

    result.fold(
      (exception) => emit(
        JobDetailState(status: JobDetailStatus.failure, job: job, error: exception),
      ),
      (updated) => emit(JobDetailState(status: JobDetailStatus.reviewed, job: updated)),
    );
  }

  @override
  Future<void> close() async {
    await _jobUpdateSubscription?.cancel();
    await _reconnectSubscription?.cancel();
    return super.close();
  }
}
