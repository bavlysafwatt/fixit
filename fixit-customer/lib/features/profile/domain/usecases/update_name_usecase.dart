import 'package:dartz/dartz.dart';

import '../../../../core/error/exceptions.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/profile.dart';
import '../repositories/profile_repository.dart';

class UpdateNameUseCase extends UseCase<Profile, String> {
  UpdateNameUseCase(this._profileRepository);

  final ProfileRepository _profileRepository;

  @override
  Future<Either<GenericException, Profile>> call(String name) {
    return _profileRepository.updateName(name);
  }
}
