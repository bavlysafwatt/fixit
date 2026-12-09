import 'package:equatable/equatable.dart';

class Address extends Equatable {
  const Address({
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

  @override
  List<Object?> get props => [id, label, districtId, details, districtName, cityId];
}
