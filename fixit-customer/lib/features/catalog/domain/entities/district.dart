import 'package:equatable/equatable.dart';

class District extends Equatable {
  const District({required this.id, required this.cityId, required this.name});

  final String id;
  final String cityId;
  final String name;

  @override
  List<Object?> get props => [id, cityId, name];
}
