import 'package:equatable/equatable.dart';

import 'job_photo.dart';
import 'job_review.dart';
import 'job_status_entry.dart';
import 'job_technician.dart';

class Job extends Equatable {
  const Job({
    required this.id,
    required this.categoryId,
    required this.categoryName,
    required this.districtId,
    required this.districtName,
    this.cityId,
    required this.addressDetails,
    required this.description,
    required this.preferredTime,
    required this.photos,
    required this.status,
    required this.statusHistory,
    required this.review,
    required this.technician,
    required this.createdAt,
    required this.updatedAt,
  });

  final String id;
  final String? categoryId;
  final String? categoryName;
  final String? districtId;
  final String? districtName;
  final String? cityId;
  final String addressDetails;
  final String description;
  final DateTime? preferredTime;
  final List<JobPhoto> photos;
  final String status;
  final List<JobStatusEntry> statusHistory;
  final JobReview? review;
  final JobTechnician? technician;
  final DateTime createdAt;
  final DateTime? updatedAt;

  bool get isPending => status == 'PENDING';

  bool get isCompleted => status == 'COMPLETED';

  bool get canEdit => isPending;

  bool get canCancel => const ['PENDING', 'ACCEPTED', 'ON_THE_WAY'].contains(status);

  bool get canReview => isCompleted && review == null;

  bool get canChat => const ['ACCEPTED', 'ON_THE_WAY', 'IN_PROGRESS'].contains(status);

  bool get isChatReadOnly => const ['COMPLETED', 'CANCELLED'].contains(status);

  @override
  List<Object?> get props => [
        id,
        categoryId,
        categoryName,
        districtId,
        districtName,
        cityId,
        addressDetails,
        description,
        preferredTime,
        photos,
        status,
        statusHistory,
        review,
        technician,
        createdAt,
        updatedAt,
      ];
}
