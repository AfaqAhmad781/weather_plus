class LocationModel {
  final String name;
  final String region;
  final String country;
  final String countryCode;
  final double latitude;
  final double longitude;

  const LocationModel({
    required this.name,
    this.region = '',
    this.country = '',
    this.countryCode = '',
    required this.latitude,
    required this.longitude,
  });

  static const mardan = LocationModel(
    name: 'Mardan',
    region: 'Khyber Pakhtunkhwa',
    country: 'Pakistan',
    countryCode: 'PK',
    latitude: 34.2728,
    longitude: 71.9202,
  );

  String get shortLabel =>
      countryCode.isEmpty ? name : '$name, $countryCode';

  String get details =>
      [region, country].where((part) => part.isNotEmpty).join(', ');

  factory LocationModel.fromJson(Map<String, dynamic> json) {
    return LocationModel(
      name: json['name'] as String,
      region: json['admin1'] as String? ?? '',
      country: json['country'] as String? ?? '',
      countryCode: json['country_code'] as String? ?? '',
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
    );
  }

  // Same keys as the API, so fromJson can read saved data too
  Map<String, dynamic> toJson() => {
        'name': name,
        'admin1': region,
        'country': country,
        'country_code': countryCode,
        'latitude': latitude,
        'longitude': longitude,
      };
}
