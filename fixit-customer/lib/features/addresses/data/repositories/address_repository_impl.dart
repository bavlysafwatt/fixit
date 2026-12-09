import 'package:dartz/dartz.dart';

import '../../../../core/error/exceptions.dart';
import '../../domain/entities/address.dart';
import '../../domain/repositories/address_repository.dart';
import '../datasources/address_remote_data_source.dart';

class AddressRepositoryImpl implements AddressRepository {
  AddressRepositoryImpl(this._remoteDataSource);

  final AddressRemoteDataSource _remoteDataSource;

  @override
  Future<Either<GenericException, List<Address>>> addAddress({
    required String label,
    required String districtId,
    required String details,
  }) async {
    try {
      final addresses = await _remoteDataSource.addAddress(
        label: label,
        districtId: districtId,
        details: details,
      );
      return Right(addresses.map((model) => model.toEntity()).toList());
    } on GenericException catch (exception) {
      return Left(exception);
    } catch (error) {
      return Left(GenericException(message: error.toString()));
    }
  }

  @override
  Future<Either<GenericException, List<Address>>> updateAddress(
    String addressId, {
    String? label,
    String? districtId,
    String? details,
  }) async {
    try {
      final addresses = await _remoteDataSource.updateAddress(
        addressId,
        label: label,
        districtId: districtId,
        details: details,
      );
      return Right(addresses.map((model) => model.toEntity()).toList());
    } on GenericException catch (exception) {
      return Left(exception);
    } catch (error) {
      return Left(GenericException(message: error.toString()));
    }
  }

  @override
  Future<Either<GenericException, Unit>> deleteAddress(String addressId) async {
    try {
      await _remoteDataSource.deleteAddress(addressId);
      return const Right(unit);
    } on GenericException catch (exception) {
      return Left(exception);
    } catch (error) {
      return Left(GenericException(message: error.toString()));
    }
  }
}
