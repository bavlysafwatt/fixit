import '../../domain/entities/job_photo.dart';

class JobPhotoModel {
  const JobPhotoModel({required this.id, required this.url});

  final String id;
  final String url;

  factory JobPhotoModel.fromJson(Map<String, dynamic> json) {
    return JobPhotoModel(
      id: (json['id'] ?? json['_id']) as String,
      url: json['url'] as String,
    );
  }

  JobPhoto toEntity() => JobPhoto(id: id, url: url);
}
