import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/error/exceptions.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/user.dart';
import '../repositories/auth_repository.dart';

class RegisterUseCase extends UseCase<User, RegisterParams> {
  RegisterUseCase(this._authRepository);

  final AuthRepository _authRepository;

  @override
  Future<Either<GenericException, User>> call(RegisterParams params) {
    if (!params.phone.startsWith('+2')) {
      params = RegisterParams(
        name: params.name,
        phone: '+2${params.phone}',
        password: params.password,
      );
    }
    return _authRepository.register(
      name: params.name,
      phone: params.phone,
      password: params.password,
    );
  }
}

class RegisterParams extends Equatable {
  const RegisterParams({
    required this.name,
    required this.phone,
    required this.password,
  });

  final String name;
  final String phone;
  final String password;

  @override
  List<Object?> get props => [name, phone, password];
}
