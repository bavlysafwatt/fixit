import 'package:dartz/dartz.dart';

import '../../../../core/error/exceptions.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/profile.dart';
import '../repositories/profile_repository.dart';

class GetMeUseCase extends UseCase<Profile, NoParams> {
  GetMeUseCase(this._profileRepository);

  final ProfileRepository _profileRepository;

  @override
  Future<Either<GenericException, Profile>> call(NoParams params) {
    return _profileRepository.getMe();
  }
}
