import 'package:equatable/equatable.dart';

import '../../../../core/error/exceptions.dart';
import '../../domain/entities/profile.dart';

enum ProfileStatus { initial, loading, loaded, failure, updating, updated }

class ProfileState extends Equatable {
  const ProfileState({this.status = ProfileStatus.initial, this.profile, this.error});

  final ProfileStatus status;
  final Profile? profile;
  final GenericException? error;

  @override
  List<Object?> get props => [status, profile, error];
}
