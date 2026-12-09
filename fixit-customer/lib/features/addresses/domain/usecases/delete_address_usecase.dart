import 'package:dartz/dartz.dart';

import '../../../../core/error/exceptions.dart';
import '../../../../core/usecase/usecase.dart';
import '../repositories/address_repository.dart';

class DeleteAddressUseCase extends UseCase<Unit, String> {
  DeleteAddressUseCase(this._addressRepository);

  final AddressRepository _addressRepository;

  @override
  Future<Either<GenericException, Unit>> call(String addressId) {
    return _addressRepository.deleteAddress(addressId);
  }
}
