import 'package:dartz/dartz.dart';

import '../../../../core/error/exceptions.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/category.dart';
import '../repositories/catalog_repository.dart';

class GetCategoriesUseCase extends UseCase<List<Category>, NoParams> {
  GetCategoriesUseCase(this._catalogRepository);

  final CatalogRepository _catalogRepository;

  @override
  Future<Either<GenericException, List<Category>>> call(NoParams params) async {
    try {
      return Right(await _catalogRepository.getCategories());
    } on GenericException catch (exception) {
      return Left(exception);
    } catch (error) {
      return Left(GenericException(message: error.toString()));
    }
  }
}
