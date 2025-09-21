import 'package:bloc_app/data/model.dart';
import 'package:bloc_app/data/web_service.dart';

class WeatherRepository {
  final WebService webService;

  WeatherRepository(this.webService);

  Future<Model> fetchWeather(String city) async {
    final data = await webService.getCurrentWeather(city);
    return Model.fromJson(data);
  }
}
