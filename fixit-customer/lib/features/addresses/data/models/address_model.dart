import '../../domain/entities/address.dart';

class AddressModel {
  const AddressModel({
    required this.id,
    required this.label,
    required this.districtId,
    required this.details,
    this.districtName,
    this.cityId,
  });

  final String id;
  final String label;
  final String districtId;
  final String details;
  final String? districtName;
  final String? cityId;

  factory AddressModel.fromJson(Map<String, dynamic> json) {
    // Saved addresses are subdocuments, so they may serialize as _id.
    // district is either a district id or a populated district object.
    final rawDistrict = json['district'] ?? json['districtId'];
    String districtId = '';
    String? districtName;
    String? cityId;

    if (rawDistrict is String) {
      districtId = rawDistrict;
    } else if (rawDistrict is Map<String, dynamic>) {
      districtId = (rawDistrict['id'] ?? rawDistrict['_id']) as String? ?? '';
      districtName = rawDistrict['name'] as String?;
      cityId = rawDistrict['cityId'] as String?;
    }

    return AddressModel(
      id: (json['id'] ?? json['_id']) as String,
      label: json['label'] as String? ?? '',
      districtId: districtId,
      details: json['details'] as String? ?? '',
      districtName: districtName,
      cityId: cityId,
    );
  }

  Address toEntity() {
    return Address(
      id: id,
      label: label,
      districtId: districtId,
      details: details,
      districtName: districtName,
      cityId: cityId,
    );
  }

  static List<AddressModel> listFromJson(List<dynamic> list) {
    return list
        .map((item) => AddressModel.fromJson(item as Map<String, dynamic>))
        .toList();
  }
}
