import 'package:equatable/equatable.dart';

import 'job_photo.dart';

class Job extends Equatable {
  const Job({
    required this.id,
    required this.categoryName,
    required this.districtName,
    required this.addressDetails,
    required this.description,
    required this.preferredTime,
    required this.photos,
    required this.status,
    required this.createdAt,
  });

  final String id;
  final String? categoryName;
  final String? districtName;
  final String addressDetails;
  final String description;
  final DateTime? preferredTime;
  final List<JobPhoto> photos;
  final String status;
  final DateTime createdAt;

  @override
  List<Object?> get props => [
        id,
        categoryName,
        districtName,
        addressDetails,
        description,
        preferredTime,
        photos,
        status,
        createdAt,
      ];
}
