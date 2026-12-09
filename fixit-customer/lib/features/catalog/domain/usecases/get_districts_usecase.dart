import 'package:dartz/dartz.dart';

import '../../../../core/error/exceptions.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/district.dart';
import '../repositories/catalog_repository.dart';

class GetDistrictsUseCase extends UseCase<List<District>, String> {
  GetDistrictsUseCase(this._catalogRepository);

  final CatalogRepository _catalogRepository;

  @override
  Future<Either<GenericException, List<District>>> call(String cityId) async {
    try {
      return Right(await _catalogRepository.getDistricts(cityId));
    } on GenericException catch (exception) {
      return Left(exception);
    } catch (error) {
      return Left(GenericException(message: error.toString()));
    }
  }
}
