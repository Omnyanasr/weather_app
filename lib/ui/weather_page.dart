import 'package:bloc_app/business_logic/cubit/weather_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class WeatherPage extends StatefulWidget {
  const WeatherPage({super.key});

  @override
  State<WeatherPage> createState() => _WeatherPageState();
}

class _WeatherPageState extends State<WeatherPage> {
  final TextEditingController _controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final weatherCubit = context.read<WeatherCubit>();

    return Scaffold(
      appBar: AppBar(title: const Text("Weather App"), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            /// 🔎 City input
            TextField(
              controller: _controller,
              decoration: InputDecoration(
                labelText: "Enter city",
                suffixIcon: IconButton(
                  icon: const Icon(Icons.search),
                  onPressed: () {
                    final city = _controller.text.trim();
                    if (city.isNotEmpty) {
                      weatherCubit.fetchWeather(city);
                    }
                  },
                ),
              ),
            ),
            const SizedBox(height: 20),

            /// 🌀 Weather State Display
            Expanded(
              child: Center(
                child: BlocBuilder<WeatherCubit, WeatherState>(
                  builder: (context, state) {
                    if (state is WeatherInitial) {
                      return const Text("Enter a city to see the weather");
                    } else if (state is WeatherLoading) {
                      return const CircularProgressIndicator();
                    } else if (state is WeatherLoaded) {
                      return Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            state.city,
                            style: const TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            "${state.temperature.toStringAsFixed(1)} °C",
                            style: const TextStyle(fontSize: 24),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            state.condition,
                            style: const TextStyle(fontSize: 20),
                          ),
                        ],
                      );
                    } else if (state is WeatherError) {
                      return Text(
                        "⚠️ ${state.message}",
                        style: const TextStyle(color: Colors.red),
                      );
                    } else {
                      return const SizedBox.shrink();
                    }
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
