import '../entities/city.dart';
import '../entities/district.dart';

abstract interface class CatalogRepository {
  Future<List<City>> getCities();

  Future<List<District>> getDistricts(String cityId);

  Future<List<District>> getAllDistricts();
}
