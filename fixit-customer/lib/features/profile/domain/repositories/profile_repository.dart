import 'package:dartz/dartz.dart';

import '../../../../core/error/exceptions.dart';
import '../entities/profile.dart';

abstract interface class ProfileRepository {
  Future<Either<GenericException, Profile>> getMe();

  Future<Either<GenericException, Profile>> updateName(String name);
}
