import '../../../addresses/data/models/address_model.dart';
import '../../domain/entities/profile.dart';

class ProfileModel {
  const ProfileModel({
    required this.id,
    required this.name,
    required this.phone,
    required this.role,
    required this.addresses,
  });

  final String id;
  final String name;
  final String phone;
  final String role;
  final List<AddressModel> addresses;

  factory ProfileModel.fromJson(Map<String, dynamic> json) {
    final savedAddresses = json['savedAddresses'] as List<dynamic>? ?? [];

    return ProfileModel(
      id: json['id'] as String,
      name: json['name'] as String,
      phone: json['phone'] as String,
      role: json['role'] as String,
      addresses: AddressModel.listFromJson(savedAddresses),
    );
  }

  Profile toEntity() {
    return Profile(
      id: id,
      name: name,
      phone: phone,
      role: role,
      addresses: addresses.map((model) => model.toEntity()).toList(),
    );
  }
}
