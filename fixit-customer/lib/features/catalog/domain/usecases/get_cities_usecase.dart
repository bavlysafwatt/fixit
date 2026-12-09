import 'package:dartz/dartz.dart';

import '../../../../core/error/exceptions.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/city.dart';
import '../repositories/catalog_repository.dart';

class GetCitiesUseCase extends UseCase<List<City>, NoParams> {
  GetCitiesUseCase(this._catalogRepository);

  final CatalogRepository _catalogRepository;

  @override
  Future<Either<GenericException, List<City>>> call(NoParams params) async {
    try {
      return Right(await _catalogRepository.getCities());
    } on GenericException catch (exception) {
      return Left(exception);
    } catch (error) {
      return Left(GenericException(message: error.toString()));
    }
  }
}
