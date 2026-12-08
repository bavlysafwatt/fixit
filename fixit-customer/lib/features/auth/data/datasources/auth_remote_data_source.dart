import '../../../../core/api/api_consumer.dart';
import '../../../../core/api/end_points.dart';
import '../models/user_model.dart';

typedef AuthResponse = ({
  UserModel user,
  String accessToken,
  String refreshToken,
});

class AuthRemoteDataSource {
  AuthRemoteDataSource(this._apiConsumer);

  final ApiConsumer _apiConsumer;

  Future<AuthResponse> login({
    required String phone,
    required String password,
  }) async {
    final response = await _apiConsumer.post(
      EndPoints.login,
      body: {'phone': phone, 'password': password},
    );

    return _mapAuthResponse(response);
  }

  Future<AuthResponse> register({
    required String name,
    required String phone,
    required String password,
  }) async {
    final response = await _apiConsumer.post(
      EndPoints.register,
      body: {
        'name': name,
        'phone': phone,
        'password': password,
        'role': 'CUSTOMER',
      },
    );

    return _mapAuthResponse(response);
  }

  Future<void> logout({required String refreshToken}) async {
    await _apiConsumer.post(
      EndPoints.logout,
      body: {'refreshToken': refreshToken},
    );
  }

  AuthResponse _mapAuthResponse(dynamic response) {
    final data = response['data'] as Map<String, dynamic>;

    return (
      user: UserModel.fromJson(data['user'] as Map<String, dynamic>),
      accessToken: data['accessToken'] as String,
      refreshToken: data['refreshToken'] as String,
    );
  }
}
