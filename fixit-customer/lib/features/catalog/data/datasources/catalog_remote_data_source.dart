import '../../../../core/api/api_consumer.dart';
import '../../../../core/api/end_points.dart';
import '../models/category_model.dart';
import '../models/city_model.dart';
import '../models/district_model.dart';

class CatalogRemoteDataSource {
  CatalogRemoteDataSource(this._apiConsumer);

  final ApiConsumer _apiConsumer;

  Future<List<CityModel>> getCities() async {
    final response = await _apiConsumer.get(EndPoints.cities);
    final cities = response['data']['cities'] as List<dynamic>;

    return cities
        .map((city) => CityModel.fromJson(city as Map<String, dynamic>))
        .toList();
  }

  Future<List<DistrictModel>> getDistricts(String cityId) async {
    final response = await _apiConsumer.get(EndPoints.districts(cityId));
    final districts = response['data']['districts'] as List<dynamic>;

    return districts
        .map((district) => DistrictModel.fromJson(district as Map<String, dynamic>))
        .toList();
  }

  Future<List<CategoryModel>> getCategories() async {
    final response = await _apiConsumer.get(EndPoints.categories);
    final categories = response['data']['categories'] as List<dynamic>;

    return categories
        .map((category) => CategoryModel.fromJson(category as Map<String, dynamic>))
        .toList();
  }
}
