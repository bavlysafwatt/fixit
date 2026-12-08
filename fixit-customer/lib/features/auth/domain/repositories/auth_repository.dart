import 'package:dartz/dartz.dart';

import '../../../../core/error/exceptions.dart';
import '../entities/user.dart';

abstract interface class AuthRepository {
  Future<Either<GenericException, User>> login({
    required String phone,
    required String password,
  });

  Future<Either<GenericException, User>> register({
    required String name,
    required String phone,
    required String password,
  });

  Future<Either<GenericException, Unit>> logout();
}
