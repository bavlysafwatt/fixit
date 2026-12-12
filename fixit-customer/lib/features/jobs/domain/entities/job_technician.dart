import 'package:equatable/equatable.dart';

class JobTechnician extends Equatable {
  const JobTechnician({
    required this.id,
    required this.name,
    this.ratingAverage,
    this.ratingCount = 0,
  });

  final String id;
  final String name;
  final double? ratingAverage;
  final int ratingCount;

  @override
  List<Object?> get props => [id, name, ratingAverage, ratingCount];
}
