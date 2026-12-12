import 'package:equatable/equatable.dart';

class JobReview extends Equatable {
  const JobReview({required this.rating, this.comment, this.createdAt});

  final int rating;
  final String? comment;
  final DateTime? createdAt;

  @override
  List<Object?> get props => [rating, comment, createdAt];
}
