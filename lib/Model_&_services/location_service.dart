import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:weather_plus/Model_&_services/location_model.dart';

class LocationService {
  static const _key = 'selected_location';

  Future<List<LocationModel>> search(String query) async {
    final uri = Uri.https('geocoding-api.open-meteo.com', '/v1/search', {
      'name': query,
      'count': '10',
      'language': 'en',
      'format': 'json',
    });

    final response = await http.get(uri).timeout(const Duration(seconds: 10));
    if (response.statusCode != 200) {
      throw Exception('Search failed (Status: ${response.statusCode})');
    }

    // "results" is missing from the response when nothing matches
    final data = jsonDecode(response.body) as Map<String, dynamic>;
    final results = data['results'] as List<dynamic>? ?? [];
    return results
        .map((item) => LocationModel.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  Future<LocationModel> loadSelected() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final saved = prefs.getString(_key);
      if (saved != null) {
        return LocationModel.fromJson(jsonDecode(saved));
      }
    } catch (_) {
      // Unreadable saved data: fall back to the default
    }
    return LocationModel.mardan;
  }

  Future<void> saveSelected(LocationModel location) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_key, jsonEncode(location.toJson()));
  }
}
