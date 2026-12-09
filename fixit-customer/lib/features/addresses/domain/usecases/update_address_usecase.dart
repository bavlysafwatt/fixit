import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/error/exceptions.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/address.dart';
import '../repositories/address_repository.dart';

class UpdateAddressUseCase extends UseCase<List<Address>, UpdateAddressParams> {
  UpdateAddressUseCase(this._addressRepository);

  final AddressRepository _addressRepository;

  @override
  Future<Either<GenericException, List<Address>>> call(UpdateAddressParams params) {
    return _addressRepository.updateAddress(
      params.addressId,
      label: params.label,
      districtId: params.districtId,
      details: params.details,
    );
  }
}

class UpdateAddressParams extends Equatable {
  const UpdateAddressParams({
    required this.addressId,
    this.label,
    this.districtId,
    this.details,
  });

  final String addressId;
  final String? label;
  final String? districtId;
  final String? details;

  @override
  List<Object?> get props => [addressId, label, districtId, details];
}
