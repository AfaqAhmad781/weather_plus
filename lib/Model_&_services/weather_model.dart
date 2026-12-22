import 'package:flutter/material.dart';

class WeatherModel {
  final double currentTemp;
  final int weatherCode;
  final int humidity;
  final double windSpeed;
  final double uvIndex;
  final List<HourlyForecast> hourly;
  final List<DailyForecast> daily;

  WeatherModel({
    required this.currentTemp,
    required this.weatherCode,
    required this.humidity,
    required this.windSpeed,
    required this.uvIndex,
    required this.hourly,
    required this.daily,
  });

  // Translates the raw JSON response into our clean WeatherModel
  factory WeatherModel.fromJson(Map<String, dynamic> json) {
    final current = json['current'];
    final hourlyJson = json['hourly'];
    final dailyJson = json['daily'];

    // 1. Parse Hourly Lists (taking the next 48 hours from the current hour)
    final List<dynamic> hourlyTimes = hourlyJson['time'];
    final List<dynamic> hourlyTemps = hourlyJson['temperature_2m'];
    final List<dynamic> hourlyCodes = hourlyJson['weather_code'];

    // Find the index matching the current hour so we don't show past hours from midnight
    final String currentTimeStr = current['time'].toString().substring(0, 13); // e.g. "2026-11-18T21"
    int startIndex = hourlyTimes.indexWhere((t) => t.toString().startsWith(currentTimeStr));
    if (startIndex == -1) startIndex = 0;

    final List<HourlyForecast> hourlyList = [];
    for (int i = startIndex; i < startIndex + 48 && i < hourlyTimes.length; i++) {
      hourlyList.add(
        HourlyForecast(
          time: hourlyTimes[i].toString(),
          temperature: (hourlyTemps[i] as num).toDouble(),
          weatherCode: (hourlyCodes[i] as num).toInt(),
        ),
      );
    }

    // 2. Parse Daily Lists (7 days)
    final List<dynamic> dailyTimes = dailyJson['time'];
    final List<dynamic> dailyCodes = dailyJson['weather_code'];
    final List<dynamic> dailyMaxTemps = dailyJson['temperature_2m_max'];
    final List<dynamic> dailyMinTemps = dailyJson['temperature_2m_min'];
    final List<dynamic> dailyRainProbs = dailyJson['precipitation_probability_max'];
    final List<dynamic> dailyUvMax = dailyJson['uv_index_max'];

    final List<DailyForecast> dailyList = [];
    for (int i = 0; i < dailyTimes.length; i++) {
      dailyList.add(
        DailyForecast(
          date: dailyTimes[i].toString(),
          weatherCode: (dailyCodes[i] as num).toInt(),
          maxTemp: (dailyMaxTemps[i] as num).toDouble(),
          minTemp: (dailyMinTemps[i] as num).toDouble(),
          rainProbability: (dailyRainProbs[i] as num).toInt(),
        ),
      );
    }

    return WeatherModel(
      currentTemp: (current['temperature_2m'] as num).toDouble(),
      weatherCode: (current['weather_code'] as num).toInt(),
      humidity: (current['relative_humidity_2m'] as num).toInt(),
      windSpeed: (current['wind_speed_10m'] as num).toDouble(),
      uvIndex: (dailyUvMax[0] as num).toDouble(), // Today's max UV index
      hourly: hourlyList,
      daily: dailyList,
    );
  }
}

class HourlyForecast {
  final String time;
  final double temperature;
  final int weatherCode;

  HourlyForecast({
    required this.time,
    required this.temperature,
    required this.weatherCode,
  });
}

class DailyForecast {
  final String date;
  final int weatherCode;
  final double maxTemp;
  final double minTemp;
  final int rainProbability;

  DailyForecast({
    required this.date,
    required this.weatherCode,
    required this.maxTemp,
    required this.minTemp,
    required this.rainProbability,
  });
}

// Helper class to convert Open-Meteo WMO codes into text and normal Flutter Icons
class WeatherHelper {
  static String getConditionText(int code) {
    switch (code) {
      case 0:
        return 'Clear Sky';
      case 1:
        return 'Mainly Clear';
      case 2:
        return 'Partly Cloudy';
      case 3:
        return 'Overcast';
      case 45:
      case 48:
        return 'Foggy';
      case 51:
      case 53:
      case 55:
        return 'Drizzle';
      case 61:
      case 63:
      case 65:
        return 'Rain';
      case 71:
      case 73:
      case 75:
        return 'Snow';
      case 80:
      case 81:
      case 82:
        return 'Rain Showers';
      case 95:
      case 96:
      case 99:
        return 'Thunderstorm';
      default:
        return 'Unknown';
    }
  }

  static IconData getConditionIcon(int code) {
    switch (code) {
      case 0:
      case 1:
        return Icons.wb_sunny_rounded;
      case 2:
        return Icons.wb_cloudy_rounded;
      case 3:
        return Icons.cloud_rounded;
      case 45:
      case 48:
        return Icons.foggy;
      case 51:
      case 53:
      case 55:
      case 61:
      case 63:
      case 65:
      case 80:
      case 81:
      case 82:
        return Icons.water_drop_rounded;
      case 71:
      case 73:
      case 75:
        return Icons.ac_unit_rounded;
      case 95:
      case 96:
      case 99:
        return Icons.thunderstorm_rounded;
      default:
        return Icons.wb_sunny_rounded;
    }
  }
}