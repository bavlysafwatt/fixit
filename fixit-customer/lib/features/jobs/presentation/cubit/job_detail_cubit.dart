import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/usecases/cancel_job_usecase.dart';
import '../../domain/usecases/get_job_usecase.dart';
import '../../domain/usecases/review_job_usecase.dart';
import 'job_detail_state.dart';

class JobDetailCubit extends Cubit<JobDetailState> {
  JobDetailCubit(this._getJob, this._cancelJob, this._reviewJob)
      : super(const JobDetailState());

  final GetJobUseCase _getJob;
  final CancelJobUseCase _cancelJob;
  final ReviewJobUseCase _reviewJob;

  Future<void> load(String jobId) async {
    emit(const JobDetailState(status: JobDetailStatus.loading));

    final result = await _getJob(jobId);

    result.fold(
      (exception) => emit(JobDetailState(status: JobDetailStatus.failure, error: exception)),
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
}
