import 'dart:convert';
import 'package:http/http.dart' as http;

class WebService {
  final String baseUrl = "http://api.weatherapi.com/v1";
  final String apiKey = "f068d00365a64af8a7c190333252109";

  Future<Map<String, dynamic>> getCurrentWeather(String city) async {
    final url = Uri.parse("$baseUrl/current.json?key=$apiKey&q=$city");

    final response = await http.get(url);

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception("Failed to load weather data");
    }
  }
}
