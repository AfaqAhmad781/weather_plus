// import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:weather_icons_animated/weather_icons_animated.dart';
import 'package:weather_plus/Model_&_services/location_model.dart';
import 'package:weather_plus/Model_&_services/location_service.dart';
import 'package:weather_plus/Model_&_services/weather_model.dart';
import 'package:weather_plus/Model_&_services/weather_services.dart';
// import 'package:weather_plus/UI/humidity_screen.dart';
// import 'package:weather_plus/UI/uvIndex_screen.dart';
// import 'package:weather_plus/UI/windspeed_screen.dart';
import 'package:weather_plus/UI/location_search_screen.dart';
import 'package:weather_plus/reusables/custom_weather_card.dart';
import 'package:weather_plus/reusables/reusable_row.dart';

class WeatherHomeScreen extends StatefulWidget {
  const WeatherHomeScreen({super.key});

  @override
  State<WeatherHomeScreen> createState() => _WeatherHomeScreenState();
}

class _WeatherHomeScreenState extends State<WeatherHomeScreen> {
  late Future<WeatherModel> _weatherFuture;
  LocationModel _location = LocationModel.mardan;

  @override
  void initState() {
    super.initState();
    _weatherFuture = _loadSavedAndFetch();
  }

  Future<WeatherModel> _loadSavedAndFetch() async {
    final saved = await LocationService().loadSelected();
    if (mounted) setState(() => _location = saved);
    return _fetch(saved);
  }

  Future<WeatherModel> _fetch(LocationModel location) {
    return WeatherService().fetchWeather(
      latitude: location.latitude,
      longitude: location.longitude,
    );
  }

  void _refreshWeather() {
    setState(() {
      _weatherFuture = _fetch(_location);
    });
  }

  Future<void> _chooseLocation() async {
    final picked = await Navigator.push<LocationModel>(
      context,
      MaterialPageRoute(
        builder: (_) => LocationSearchScreen(selected: _location),
      ),
    );
    if (picked == null || !mounted) return;

    setState(() {
      _location = picked;
      _weatherFuture = _fetch(picked);
    });
    await LocationService().saveSelected(picked);
  }

  // void _showBlurredDialog(Widget screen) {
  //   showGeneralDialog(
  //     context: context,
  //     barrierDismissible: true,
  //     barrierLabel: 'Dismiss',
  //     barrierColor: Colors.black.withOpacity(0.3),
  //     transitionDuration: const Duration(milliseconds: 200),
  //     pageBuilder: (context, animation, secondaryAnimation) {
  //       return BackdropFilter(
  //         filter: ImageFilter.blur(sigmaX: 8.0, sigmaY: 8.0),
  //         child: Center(
  //           child: Dialog(
  //             backgroundColor: Colors.transparent,
  //             insetPadding: const EdgeInsets.symmetric(
  //               horizontal: 20,
  //               vertical: 24,
  //             ),
  //             child: ConstrainedBox(
  //               constraints: BoxConstraints(
  //                 maxWidth: MediaQuery.of(context).size.width * 0.85,
  //                 maxHeight: MediaQuery.of(context).size.height * 0.6,
  //               ),
  //               child: ClipRRect(
  //                 borderRadius: BorderRadius.circular(20),
  //                 child: screen,
  //               ),
  //             ),
  //           ),
  //         ),
  //       );
  //     },
  //   );
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF0F2027), Color(0xFF203A43), Color(0xFF2C5364)],
            begin: Alignment.bottomCenter,
            end: Alignment.topCenter,
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            child: FutureBuilder<WeatherModel>(
              future: _weatherFuture,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(
                    child: CircularProgressIndicator(color: Colors.white),
                  );
                }

                if (snapshot.hasError) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(
                          Icons.wifi_off_rounded,
                          color: Colors.white70,
                          size: 48,
                        ),
                        const SizedBox(height: 12),
                        const Text(
                          'Failed to load weather data',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                          ),
                        ),
                        const SizedBox(height: 16),
                        ElevatedButton(
                          onPressed: _refreshWeather,
                          child: const Text('Retry'),
                        ),
                        TextButton(
                          onPressed: _chooseLocation,
                          child: const Text(
                            'Change location',
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                      ],
                    ),
                  );
                }

                final weather = snapshot.data!;

                return SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          IconButton(
                            onPressed: _refreshWeather,
                            icon: const Icon(Icons.refresh, color: Colors.white),
                          ),
                          Expanded(
                            child: InkWell(
                              onTap: _chooseLocation,
                              borderRadius: BorderRadius.circular(12),
                              child: Padding(
                                padding: const EdgeInsets.all(8),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    const Icon(Icons.location_on, color: Colors.white, size: 18),
                                    const SizedBox(width: 5),
                                    Flexible(
                                      child: Text(
                                        _location.shortLabel,
                                        overflow: TextOverflow.ellipsis,
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 18,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ),
                                    const Icon(Icons.arrow_drop_down, color: Colors.white),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          IconButton(
                            onPressed: _chooseLocation,
                            icon: const Icon(Icons.search, color: Colors.white),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      CustomWeatherCard(
                        width: double.infinity,
                        child: Column(
                          children: [
                            Icon(
                              WeatherHelper.getConditionIcon(weather.weatherCode),
                              color: Colors.amber,
                              size: 44,
                            ),
                            const SizedBox(height: 8),
                            Text(
                              '${weather.currentTemp.round()}°',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 64,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              WeatherHelper.getConditionText(weather.weatherCode),
                              style: const TextStyle(
                                color: Colors.white70,
                                fontSize: 18,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: CustomWeatherCard(
                              width: double.infinity,
                              // onTap: () => _showBlurredDialog(
                              //   const HumidityScreen(),
                              // ),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  const Icon(
                                    Icons.water_drop,
                                    color: Colors.lightBlueAccent,
                                    size: 20,
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    '${weather.humidity}%',
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 15,
                                    ),
                                  ),
                                  const Text(
                                    'Humidity',
                                    style: TextStyle(
                                      color: Colors.white70,
                                      fontSize: 11,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: CustomWeatherCard(
                              width: double.infinity,
                              // onTap: () => _showBlurredDialog(
                              //   const WindspeedScreen(),
                              // ),
                              child: Column(
                                children: [
                                  WeatherIcon(
                                    icon: WeatherIcons.named('dust-wind'),
                                    format: WeatherIconFormat.svgAnimated,
                                    style: WeatherIconStyle.fill,
                                    size: 20,
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    '${weather.windSpeed.round()} km/h',
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 15,
                                    ),
                                  ),
                                  const Text(
                                    'Wind speed',
                                    style: TextStyle(
                                      color: Colors.white70,
                                      fontSize: 11,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: CustomWeatherCard(
                              width: double.infinity,
                              // onTap: () => _showBlurredDialog(
                              //   const UvindexScreen(),
                              // ),
                              child: Column(
                                children: [
                                  const Icon(
                                    Icons.sunny,
                                    color: Colors.amber,
                                    size: 20,
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    weather.uvIndex.toStringAsFixed(1),
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 15,
                                    ),
                                  ),
                                  const Text(
                                    'UV index',
                                    style: TextStyle(
                                      color: Colors.white70,
                                      fontSize: 11,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      const Text(
                        'Hourly Forecast',
                        style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 12),
                      SizedBox(
                        height: 135,
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          physics: const BouncingScrollPhysics(),
                          itemCount: weather.hourly.length,
                          itemBuilder: (context, index) {
                            final item = weather.hourly[index];
                            final parsedTime = DateTime.parse(item.time);
                            final formattedHour = index == 0
                                ? 'Now'
                                : DateFormat('h a').format(parsedTime);

                            return Padding(
                              padding: const EdgeInsets.only(right: 10.0),
                              child: CustomWeatherCard(
                                width: 105,
                                height: 135,
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      formattedHour,
                                      style: const TextStyle(
                                        color: Colors.white70,
                                        fontSize: 13,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                    Icon(
                                      WeatherHelper.getConditionIcon(item.weatherCode),
                                      color: Colors.amber,
                                      size: 26,
                                    ),
                                    Text(
                                      '${item.temperature.round()}°',
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                      const SizedBox(height: 16),
                      const Text(
                        '7-day quick view',
                        style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 12),
                      CustomWeatherCard(
                        width: double.infinity,
                        child: Column(
                          children: List.generate(weather.daily.length, (index) {
                            final dayItem = weather.daily[index];
                            final parsedDate = DateTime.parse(dayItem.date);
                            final dayLabel = index == 0
                                ? 'Today'
                                : DateFormat('EEE').format(parsedDate);

                            return ReusableRow(
                              day: dayLabel,
                              icon: WeatherHelper.getConditionIcon(dayItem.weatherCode),
                              rainPercentage: dayItem.rainProbability > 0
                                  ? '${dayItem.rainProbability}'
                                  : '',
                              condition: WeatherHelper.getConditionText(dayItem.weatherCode),
                              maxTemp: '${dayItem.maxTemp.round()}',
                              minTemp: '${dayItem.minTemp.round()}',
                              isLastItem: index == weather.daily.length - 1,
                            );
                          }),
                        ),
                      ),
                      const SizedBox(height: 20),
                    ],
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}