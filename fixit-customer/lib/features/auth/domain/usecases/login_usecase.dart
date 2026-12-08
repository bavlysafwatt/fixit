import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/error/exceptions.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/user.dart';
import '../repositories/auth_repository.dart';

class LoginUseCase extends UseCase<User, LoginParams> {
  LoginUseCase(this._authRepository);

  final AuthRepository _authRepository;

  @override
  Future<Either<GenericException, User>> call(LoginParams params) {
    if (!params.phone.startsWith('+2')) {
      params = LoginParams(
        phone: '+2${params.phone}',
        password: params.password,
      );
    }
    return _authRepository.login(
      phone: params.phone,
      password: params.password,
    );
  }
}

class LoginParams extends Equatable {
  const LoginParams({required this.phone, required this.password});

  final String phone;
  final String password;

  @override
  List<Object?> get props => [phone, password];
}
