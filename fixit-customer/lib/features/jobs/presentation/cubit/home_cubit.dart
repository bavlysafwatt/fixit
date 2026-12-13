import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/realtime/socket_job_update_event.dart';
import '../../../../core/realtime/socket_service.dart';
import '../../domain/usecases/get_my_jobs_usecase.dart';
import 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit(this._getMyJobs, this._socketService) : super(const HomeState());

  static const int _pageSize = 10;

  final GetMyJobsUseCase _getMyJobs;
  final SocketService _socketService;

  StreamSubscription<SocketJobUpdateEvent>? _jobUpdateSubscription;
  StreamSubscription<void>? _reconnectSubscription;

  /// Connects the socket once and keeps the list live.
  Future<void> startRealtime() async {
    await _socketService.connect();

    _jobUpdateSubscription ??= _socketService.jobUpdateStream.listen((_) {
      _refreshQuietly();
    });

    _reconnectSubscription ??= _socketService.reconnectStream.listen((_) {
      _refreshQuietly();
    });
  }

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

  /// Reloads page 1 without flashing the loading state (used for socket updates).
  Future<void> _refreshQuietly() async {
    final result = await _getMyJobs(
      GetMyJobsParams(page: 1, limit: _pageSize, status: state.statusFilter),
    );

    result.fold(
      (_) {},
      (data) => emit(
        HomeState(
          status: HomeStatus.loaded,
          jobs: data.jobs,
          hasMore: data.hasMore,
          page: 1,
          statusFilter: state.statusFilter,
        ),
      ),
    );
  }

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
      GetMyJobsParams(page: nextPage, limit: _pageSize, status: state.statusFilter),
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

  @override
  Future<void> close() async {
    await _jobUpdateSubscription?.cancel();
    await _reconnectSubscription?.cancel();
    return super.close();
  }
}
