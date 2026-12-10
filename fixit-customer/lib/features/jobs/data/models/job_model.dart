import '../../domain/entities/job.dart';
import 'job_photo_model.dart';

class JobModel {
  const JobModel({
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
  final List<JobPhotoModel> photos;
  final String status;
  final DateTime createdAt;

  factory JobModel.fromJson(Map<String, dynamic> json) {
    final category = json['category'];
    final district = json['district'];
    final rawPreferredTime = json['preferredTime'];
    final rawPhotos = json['photos'] as List<dynamic>? ?? [];

    return JobModel(
      id: json['id'] as String,
      categoryName: category is Map<String, dynamic> ? category['name'] as String? : null,
      districtName: district is Map<String, dynamic> ? district['name'] as String? : null,
      addressDetails: json['addressDetails'] as String? ?? '',
      description: json['description'] as String? ?? '',
      preferredTime:
          rawPreferredTime is String ? DateTime.tryParse(rawPreferredTime) : null,
      photos: rawPhotos
          .map((photo) => JobPhotoModel.fromJson(photo as Map<String, dynamic>))
          .toList(),
      status: json['status'] as String? ?? '',
      createdAt:
          DateTime.tryParse(json['createdAt'] as String? ?? '') ?? DateTime.now(),
    );
  }

  Job toEntity() {
    return Job(
      id: id,
      categoryName: categoryName,
      districtName: districtName,
      addressDetails: addressDetails,
      description: description,
      preferredTime: preferredTime,
      photos: photos.map((photo) => photo.toEntity()).toList(),
      status: status,
      createdAt: createdAt,
    );
  }
}
