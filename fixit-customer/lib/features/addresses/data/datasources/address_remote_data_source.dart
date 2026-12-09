import '../../../../core/api/api_consumer.dart';
import '../../../../core/api/end_points.dart';
import '../models/address_model.dart';

class AddressRemoteDataSource {
  AddressRemoteDataSource(this._apiConsumer);

  final ApiConsumer _apiConsumer;

  Future<List<AddressModel>> addAddress({
    required String label,
    required String districtId,
    required String details,
  }) async {
    final response = await _apiConsumer.post(
      EndPoints.addresses,
      body: {'label': label, 'districtId': districtId, 'details': details},
    );

    return _addressesFrom(response);
  }

  Future<List<AddressModel>> updateAddress(
    String addressId, {
    String? label,
    String? districtId,
    String? details,
  }) async {
    final body = <String, dynamic>{};
    if (label != null) body['label'] = label;
    if (districtId != null) body['districtId'] = districtId;
    if (details != null) body['details'] = details;

    final response = await _apiConsumer.patch(
      '${EndPoints.addresses}/$addressId',
      body: body,
    );

    return _addressesFrom(response);
  }

  Future<void> deleteAddress(String addressId) async {
    await _apiConsumer.delete('${EndPoints.addresses}/$addressId');
  }

  List<AddressModel> _addressesFrom(dynamic response) {
    final addresses = response['data']['addresses'] as List<dynamic>;
    return AddressModel.listFromJson(addresses);
  }
}
