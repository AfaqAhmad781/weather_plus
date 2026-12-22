WEATHER PLUS

============



A clean, modern cross-platform weather app built with Flutter & Dart, powered by two Open-Meteo REST APIs (Geocoding & Forecast). Features real-time weather conditions, a 48-hour hourly forecast, a 7-day outlook, global city search, and local persistence.



------------------------------------------------------------------------

FEATURES

------------------------------------------------------------------------

- Global City Search: Search for cities worldwide with debounced input (400ms) and request tracking to avoid unnecessary API calls.

- Local Persistence: Automatically remembers your last selected location using SharedPreferences (defaults to Mardan, PK on first launch).

- Real-Time Weather: Displays current temperature, condition label & icon, humidity, wind speed (with an animated SVG icon), and UV index.

- 48-Hour Hourly Forecast: Horizontally scrollable forecast cards starting from the current hour.

- 7-Day Quick View: Daily outlook showing condition icons, rain probability percentage, condition labels, and high/low temperatures.

- Custom Glassmorphic UI: Dark gradient backdrop paired with translucent frosted cards and tactile AnimatedScale press animations.

- WMO Weather Code Mapping: Converts raw Open-Meteo WMO codes into human-readable labels and Flutter icons.

- Error Handling: Includes loading states, a clean offline/error view, and quick Retry / Change Location actions.



------------------------------------------------------------------------

TECH STACK & PACKAGES

------------------------------------------------------------------------

- Framework: Flutter & Dart

- APIs:

  - Open-Meteo Forecast API (https://open-meteo.com/) - current, hourly & daily weather (no API key required)

  - Open-Meteo Geocoding API (https://open-meteo.com/en/docs/geocoding-api) - global city search (no API key required)

- Key Packages:

  - http: REST API requests

  - shared_preferences: Local storage for the selected city

  - intl: Date and time formatting (h a, EEE)

  - weather_icons_animated: Animated SVG weather icons



------------------------------------------------------------------------

PROJECT STRUCTURE

------------------------------------------------------------------------

lib/

|-- main.dart                          (App entry point & dark theme setup)

|-- Model_&_services/

|   |-- location_model.dart            (Location data model & default Mardan fallback)

|   |-- location_service.dart          (Geocoding API search & SharedPreferences persistence)

|   |-- weather_model.dart             (Weather, Hourly & Daily models + WeatherHelper WMO mapping)

|   `-- weather_services.dart          (Open-Meteo Forecast API client)

|-- reusables/

|   |-- custom_weather_card.dart       (Glassmorphic card with press-scale animation)

|   `-- reusable_row.dart              (Overflow-safe 7-day forecast row)

`-- UI/

    |-- weather_home_screen.dart       (Main dashboard with FutureBuilder & pull/tap refresh)

    |-- location_search_screen.dart    (Debounced city search screen)

    |-- humidity_screen.dart           (Placeholder detail screen - planned)

    |-- windspeed_screen.dart          (Placeholder detail screen - planned)

    `-- uvIndex_screen.dart            (Placeholder detail screen - planned)



------------------------------------------------------------------------

GETTING STARTED

------------------------------------------------------------------------

1. Clone the repository:

   git clone https://github.com/AfaqAhmad781/weather_plus.git

   cd weather_plus



2. Install dependencies:

   flutter pub get



3. Run the app:

   flutter run



(No API keys or .env setup required - both Open-Meteo endpoints are public and keyless.)



------------------------------------------------------------------------

ROADMAP

------------------------------------------------------------------------

[ ] Complete detailed modal/dialog views for Humidity, Wind Speed, and UV Index

[ ] Add pull-to-refresh and saved favorite locations list

[ ] Support Celsius / Fahrenheit unit toggling



------------------------------------------------------------------------

AUTHOR

------------------------------------------------------------------------

Afaq Ahmad

GitHub: https://github.com/AfaqAhmad781