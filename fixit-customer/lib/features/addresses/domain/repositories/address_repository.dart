import 'package:dartz/dartz.dart';

import '../../../../core/error/exceptions.dart';
import '../entities/address.dart';

abstract interface class AddressRepository {
  Future<Either<GenericException, List<Address>>> addAddress({
    required String label,
    required String districtId,
    required String details,
  });

  Future<Either<GenericException, List<Address>>> updateAddress(
    String addressId, {
    String? label,
    String? districtId,
    String? details,
  });

  Future<Either<GenericException, Unit>> deleteAddress(String addressId);
}
