import 'package:dartz/dartz.dart';

import '../../../../core/error/exceptions.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/splash_destination.dart';
import '../repositories/splash_repository.dart';

class GetInitialDestination
    extends UseCase<SplashDestination, NoParams> {
  GetInitialDestination(this._splashRepository);

  final SplashRepository _splashRepository;

  @override
  Future<Either<GenericException, SplashDestination>> call(
    NoParams params,
  ) async {
    try {
      final destination = await _splashRepository.getInitialDestination();
      return Right(destination);
    } on GenericException catch (exception) {
      return Left(exception);
    } catch (error) {
      return Left(GenericException(message: error.toString()));
    }
  }
}
