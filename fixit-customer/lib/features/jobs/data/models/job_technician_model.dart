import '../../domain/entities/job_technician.dart';

class JobTechnicianModel {
  const JobTechnicianModel({
    required this.id,
    required this.name,
    this.ratingAverage,
    this.ratingCount = 0,
  });

  final String id;
  final String name;
  final double? ratingAverage;
  final int ratingCount;

  factory JobTechnicianModel.fromJson(Map<String, dynamic> json) {
    final rating = json['rating'];

    return JobTechnicianModel(
      id: json['id'] as String? ?? '',
      name: json['name'] as String? ?? '',
      ratingAverage: rating is Map<String, dynamic>
          ? (rating['average'] as num?)?.toDouble()
          : null,
      ratingCount: rating is Map<String, dynamic>
          ? (rating['count'] as num?)?.toInt() ?? 0
          : 0,
    );
  }

  JobTechnician toEntity() {
    return JobTechnician(
      id: id,
      name: name,
      ratingAverage: ratingAverage,
      ratingCount: ratingCount,
    );
  }
}
