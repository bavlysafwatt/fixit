import '../../domain/entities/job.dart';
import 'job_photo_model.dart';
import 'job_review_model.dart';
import 'job_status_entry_model.dart';
import 'job_technician_model.dart';

class JobModel {
  const JobModel({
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
  final List<JobPhotoModel> photos;
  final String status;
  final List<JobStatusEntryModel> statusHistory;
  final JobReviewModel? review;
  final JobTechnicianModel? technician;
  final DateTime createdAt;
  final DateTime? updatedAt;

  factory JobModel.fromJson(Map<String, dynamic> json) {
    final category = json['category'];
    final district = json['district'];
    final rawPreferredTime = json['preferredTime'];
    final rawPhotos = json['photos'] as List<dynamic>? ?? [];
    final rawHistory = json['statusHistory'] as List<dynamic>? ?? [];
    final rawReview = json['review'];
    final rawTechnician = json['technician'];

    final hasReview = rawReview is Map<String, dynamic> && rawReview['rating'] != null;

    return JobModel(
      id: json['id'] as String,
      categoryId: category is Map<String, dynamic> ? category['id'] as String? : null,
      categoryName: category is Map<String, dynamic> ? category['name'] as String? : null,
      districtId: district is Map<String, dynamic> ? district['id'] as String? : null,
      districtName: district is Map<String, dynamic> ? district['name'] as String? : null,
      cityId: district is Map<String, dynamic> ? district['cityId'] as String? : null,
      addressDetails: json['addressDetails'] as String? ?? '',
      description: json['description'] as String? ?? '',
      preferredTime:
          rawPreferredTime is String ? DateTime.tryParse(rawPreferredTime) : null,
      photos: rawPhotos
          .map((photo) => JobPhotoModel.fromJson(photo as Map<String, dynamic>))
          .toList(),
      status: json['status'] as String? ?? '',
      statusHistory: rawHistory
          .map((entry) => JobStatusEntryModel.fromJson(entry as Map<String, dynamic>))
          .toList(),
      review: hasReview ? JobReviewModel.fromJson(rawReview) : null,
      technician: rawTechnician is Map<String, dynamic>
          ? JobTechnicianModel.fromJson(rawTechnician)
          : null,
      createdAt:
          DateTime.tryParse(json['createdAt'] as String? ?? '') ?? DateTime.now(),
      updatedAt: DateTime.tryParse(json['updatedAt'] as String? ?? ''),
    );
  }

  Job toEntity() {
    return Job(
      id: id,
      categoryId: categoryId,
      categoryName: categoryName,
      districtId: districtId,
      districtName: districtName,
      cityId: cityId,
      addressDetails: addressDetails,
      description: description,
      preferredTime: preferredTime,
      photos: photos.map((photo) => photo.toEntity()).toList(),
      status: status,
      statusHistory: statusHistory.map((entry) => entry.toEntity()).toList(),
      review: review?.toEntity(),
      technician: technician?.toEntity(),
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }
}
