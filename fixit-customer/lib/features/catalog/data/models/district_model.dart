import '../../domain/entities/district.dart';

class DistrictModel {
  const DistrictModel({required this.id, required this.cityId, required this.name});

  final String id;
  final String cityId;
  final String name;

  factory DistrictModel.fromJson(Map<String, dynamic> json) {
    return DistrictModel(
      id: json['id'] as String,
      cityId: json['cityId'] as String,
      name: json['name'] as String,
    );
  }

  District toEntity() => District(id: id, cityId: cityId, name: name);
}
