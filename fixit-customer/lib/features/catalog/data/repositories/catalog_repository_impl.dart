import '../../domain/entities/category.dart';
import '../../domain/entities/city.dart';
import '../../domain/entities/district.dart';
import '../../domain/repositories/catalog_repository.dart';
import '../datasources/catalog_remote_data_source.dart';

class CatalogRepositoryImpl implements CatalogRepository {
  CatalogRepositoryImpl(this._remoteDataSource);

  final CatalogRemoteDataSource _remoteDataSource;

  List<City>? _citiesCache;
  List<Category>? _categoriesCache;
  final Map<String, List<District>> _districtsCache = {};

  @override
  Future<List<City>> getCities() async {
    final cached = _citiesCache;
    if (cached != null) {
      return cached;
    }

    final cities = (await _remoteDataSource.getCities())
        .map((model) => model.toEntity())
        .toList();

    _citiesCache = cities;
    return cities;
  }

  @override
  Future<List<District>> getDistricts(String cityId) async {
    final cached = _districtsCache[cityId];
    if (cached != null) {
      return cached;
    }

    final districts = (await _remoteDataSource.getDistricts(cityId))
        .map((model) => model.toEntity())
        .toList();

    _districtsCache[cityId] = districts;
    return districts;
  }

  @override
  Future<List<Category>> getCategories() async {
    final cached = _categoriesCache;
    if (cached != null) {
      return cached;
    }

    final categories = (await _remoteDataSource.getCategories())
        .map((model) => model.toEntity())
        .toList();

    _categoriesCache = categories;
    return categories;
  }
}
