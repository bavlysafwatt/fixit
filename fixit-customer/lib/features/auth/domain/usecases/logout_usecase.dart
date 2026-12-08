import 'package:dartz/dartz.dart';

import '../../../../core/error/exceptions.dart';
import '../../../../core/usecase/usecase.dart';
import '../repositories/auth_repository.dart';

class LogoutUseCase extends UseCase<Unit, NoParams> {
  LogoutUseCase(this._authRepository);

  final AuthRepository _authRepository;

  @override
  Future<Either<GenericException, Unit>> call(NoParams params) {
    return _authRepository.logout();
  }
}
