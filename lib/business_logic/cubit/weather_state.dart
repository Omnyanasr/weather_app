part of 'weather_cubit.dart';

@immutable
sealed class WeatherState {}

final class WeatherInitial extends WeatherState {}

final class WeatherLoading extends WeatherState {}

final class WeatherLoaded extends WeatherState {
  final String city;
  final double temperature;
  final String condition;

  WeatherLoaded({
    required this.city,
    required this.temperature,
    required this.condition,
  });
}

final class WeatherError extends WeatherState {
  final String message;

  WeatherError(this.message);
}
