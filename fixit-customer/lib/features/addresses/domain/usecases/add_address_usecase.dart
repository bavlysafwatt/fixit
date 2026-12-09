import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/error/exceptions.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/address.dart';
import '../repositories/address_repository.dart';

class AddAddressUseCase extends UseCase<List<Address>, AddressParams> {
  AddAddressUseCase(this._addressRepository);

  final AddressRepository _addressRepository;

  @override
  Future<Either<GenericException, List<Address>>> call(AddressParams params) {
    return _addressRepository.addAddress(
      label: params.label,
      districtId: params.districtId,
      details: params.details,
    );
  }
}

class AddressParams extends Equatable {
  const AddressParams({
    required this.label,
    required this.districtId,
    required this.details,
  });

  final String label;
  final String districtId;
  final String details;

  @override
  List<Object?> get props => [label, districtId, details];
}
