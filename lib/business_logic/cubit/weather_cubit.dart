import 'package:bloc/bloc.dart';
import 'package:bloc_app/data/model.dart';
import 'package:bloc_app/data/repo.dart';
import 'package:meta/meta.dart';
part 'weather_state.dart';

class WeatherCubit extends Cubit<WeatherState> {
  final WeatherRepository repository;

  WeatherCubit(this.repository) : super(WeatherInitial());

  Future<void> fetchWeather(String city) async {
    try {
      emit(WeatherLoading());
      final Model weather = await repository.fetchWeather(city);
      emit(
        WeatherLoaded(
          city: weather.city,
          temperature: weather.temperature,
          condition: weather.condition,
        ),
      );
    } catch (e) {
      emit(WeatherError(e.toString()));
    }
  }
}
