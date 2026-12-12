import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/usecases/get_my_jobs_usecase.dart';
import 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit(this._getMyJobs) : super(const HomeState());

  static const int _pageSize = 10;

  final GetMyJobsUseCase _getMyJobs;

  Future<void> load({String? statusFilter}) async {
    emit(HomeState(status: HomeStatus.loading, statusFilter: statusFilter));

    final result = await _getMyJobs(
      GetMyJobsParams(page: 1, limit: _pageSize, status: statusFilter),
    );

    result.fold(
      (exception) => emit(
        HomeState(
          status: HomeStatus.failure,
          statusFilter: statusFilter,
          error: exception,
        ),
      ),
      (data) => emit(
        HomeState(
          status: HomeStatus.loaded,
          jobs: data.jobs,
          hasMore: data.hasMore,
          page: 1,
          statusFilter: statusFilter,
        ),
      ),
    );
  }

  Future<void> refresh() => load(statusFilter: state.statusFilter);

  Future<void> loadMore() async {
    if (!state.hasMore || state.status == HomeStatus.loadingMore) {
      return;
    }

    emit(
      HomeState(
        status: HomeStatus.loadingMore,
        jobs: state.jobs,
        statusFilter: state.statusFilter,
        hasMore: state.hasMore,
        page: state.page,
      ),
    );

    final nextPage = state.page + 1;
    final result = await _getMyJobs(
      GetMyJobsParams(
        page: nextPage,
        limit: _pageSize,
        status: state.statusFilter,
      ),
    );

    result.fold(
      (exception) => emit(
        HomeState(
          status: HomeStatus.failure,
          jobs: state.jobs,
          statusFilter: state.statusFilter,
          hasMore: state.hasMore,
          page: state.page,
          error: exception,
        ),
      ),
      (data) => emit(
        HomeState(
          status: HomeStatus.loaded,
          jobs: [...state.jobs, ...data.jobs],
          statusFilter: state.statusFilter,
          hasMore: data.hasMore,
          page: nextPage,
        ),
      ),
    );
  }
}
