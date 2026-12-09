import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/usecase/usecase.dart';
import '../../domain/usecases/get_me_usecase.dart';
import '../../domain/usecases/update_name_usecase.dart';
import 'profile_state.dart';

class ProfileCubit extends Cubit<ProfileState> {
  ProfileCubit(this._getMe, this._updateName) : super(const ProfileState());

  final GetMeUseCase _getMe;
  final UpdateNameUseCase _updateName;

  Future<void> load() async {
    emit(const ProfileState(status: ProfileStatus.loading));

    final result = await _getMe(const NoParams());

    result.fold(
      (exception) => emit(ProfileState(status: ProfileStatus.failure, error: exception)),
      (profile) => emit(ProfileState(status: ProfileStatus.loaded, profile: profile)),
    );
  }

  Future<void> updateName(String name) async {
    emit(ProfileState(status: ProfileStatus.updating, profile: state.profile));

    final result = await _updateName(name);

    result.fold(
      (exception) => emit(
        ProfileState(
          status: ProfileStatus.failure,
          profile: state.profile,
          error: exception,
        ),
      ),
      (profile) => emit(ProfileState(status: ProfileStatus.updated, profile: profile)),
    );
  }
}
