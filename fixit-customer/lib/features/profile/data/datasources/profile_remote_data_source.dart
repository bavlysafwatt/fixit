import '../../../../core/api/api_consumer.dart';
import '../../../../core/api/end_points.dart';
import '../models/profile_model.dart';

class ProfileRemoteDataSource {
  ProfileRemoteDataSource(this._apiConsumer);

  final ApiConsumer _apiConsumer;

  Future<ProfileModel> getMe() async {
    final response = await _apiConsumer.get(EndPoints.me);
    return ProfileModel.fromJson(response['data']['user'] as Map<String, dynamic>);
  }

  Future<ProfileModel> updateName(String name) async {
    final response = await _apiConsumer.patch(EndPoints.me, body: {'name': name});
    return ProfileModel.fromJson(response['data']['user'] as Map<String, dynamic>);
  }
}
