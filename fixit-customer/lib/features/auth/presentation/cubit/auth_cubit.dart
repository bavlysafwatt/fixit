import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/usecases/login_usecase.dart';
import '../../domain/usecases/register_usecase.dart';
import 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit(this._loginUseCase, this._registerUseCase)
    : super(const AuthState());

  final LoginUseCase _loginUseCase;
  final RegisterUseCase _registerUseCase;

  Future<void> login({required String phone, required String password}) async {
    emit(const AuthState(status: AuthFormStatus.loading));

    final result = await _loginUseCase(
      LoginParams(phone: phone, password: password),
    );

    result.fold(
      (exception) => emit(
        AuthState(status: AuthFormStatus.failure, error: exception),
      ),
      (user) => emit(AuthState(status: AuthFormStatus.success, user: user)),
    );
  }

  Future<void> register({
    required String name,
    required String phone,
    required String password,
  }) async {
    emit(const AuthState(status: AuthFormStatus.loading));

    final result = await _registerUseCase(
      RegisterParams(name: name, phone: phone, password: password),
    );

    result.fold(
      (exception) => emit(
        AuthState(status: AuthFormStatus.failure, error: exception),
      ),
      (user) => emit(AuthState(status: AuthFormStatus.success, user: user)),
    );
  }

  void reset() => emit(const AuthState());
}
