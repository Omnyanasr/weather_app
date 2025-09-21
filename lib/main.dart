import 'package:bloc_app/business_logic/cubit/weather_cubit.dart';
import 'package:bloc_app/data/repo.dart';
import 'package:bloc_app/data/web_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'ui/weather_page.dart';

void main() {
  final webService = WebService();
  final repository = WeatherRepository(webService);

  runApp(MyApp(repository: repository));
}

class MyApp extends StatelessWidget {
  final WeatherRepository repository;

  const MyApp({super.key, required this.repository});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Weather App',
      debugShowCheckedModeBanner: false,
      home: BlocProvider(
        create: (_) => WeatherCubit(repository),
        child: const WeatherPage(),
      ),
    );
  }
}
