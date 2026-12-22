import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:weather_plus/Model_&_services/weather_model.dart';

class WeatherService {
  // Fetches weather data for given coordinates (defaults to Mardan coordinates)
  Future<WeatherModel> fetchWeather({
    double latitude = 34.2728,
    double longitude = 71.9202,
  }) async {
    final uri = Uri.https(
      'api.open-meteo.com',
      '/v1/forecast',
      {
        'latitude': latitude.toString(),
        'longitude': longitude.toString(),
        'current': 'temperature_2m,weather_code,relative_humidity_2m,wind_speed_10m',
        'hourly': 'temperature_2m,weather_code,wind_speed_10m,relative_humidity_2m',
        'daily': 'weather_code,temperature_2m_max,temperature_2m_min,precipitation_probability_max,uv_index_max',
        'timezone': 'auto',
      },
    );

    final response = await http.get(uri);

    if (response.statusCode == 200) {
      final Map<String, dynamic> jsonData = jsonDecode(response.body);
      return WeatherModel.fromJson(jsonData);
    } else {
      throw Exception('Failed to load weather data (Status: ${response.statusCode})');
    }
  }
}