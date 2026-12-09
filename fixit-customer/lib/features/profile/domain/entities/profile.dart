import 'package:equatable/equatable.dart';

import '../../../addresses/domain/entities/address.dart';

class Profile extends Equatable {
  const Profile({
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
  final List<Address> addresses;

  @override
  List<Object?> get props => [id, name, phone, role, addresses];
}
