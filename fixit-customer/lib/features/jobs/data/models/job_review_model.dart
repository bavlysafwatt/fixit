import '../../domain/entities/job_review.dart';

class JobReviewModel {
  const JobReviewModel({required this.rating, this.comment, this.createdAt});

  final int rating;
  final String? comment;
  final DateTime? createdAt;

  factory JobReviewModel.fromJson(Map<String, dynamic> json) {
    return JobReviewModel(
      rating: (json['rating'] as num?)?.toInt() ?? 0,
      comment: json['comment'] as String?,
      createdAt: DateTime.tryParse(json['createdAt'] as String? ?? ''),
    );
  }

  JobReview toEntity() => JobReview(rating: rating, comment: comment, createdAt: createdAt);
}
