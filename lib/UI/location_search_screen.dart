import 'dart:async';
import 'package:flutter/material.dart';
import 'package:weather_plus/Model_&_services/location_model.dart';
import 'package:weather_plus/Model_&_services/location_service.dart';

class LocationSearchScreen extends StatefulWidget {
  final LocationModel selected;

  const LocationSearchScreen({super.key, required this.selected});

  @override
  State<LocationSearchScreen> createState() => _LocationSearchScreenState();
}

class _LocationSearchScreenState extends State<LocationSearchScreen> {
  final _controller = TextEditingController();
  Timer? _debounce;
  List<LocationModel> _results = [];
  String? _message;
  bool _loading = false;
  int _requestId = 0;

  @override
  void dispose() {
    _debounce?.cancel();
    _controller.dispose();
    super.dispose();
  }

  void _onChanged(String text) {
    _debounce?.cancel();
    final query = text.trim();
    final id = ++_requestId; // makes any older reply outdated

    setState(() {
      _results = [];
      _message = null;
      _loading = query.length >= 2;
    });
    if (query.length < 2) return;

    // Wait until the user pauses typing before calling the API
    _debounce = Timer(const Duration(milliseconds: 400), () async {
      List<LocationModel> results = [];
      String? message;
      try {
        results = await LocationService().search(query);
        if (results.isEmpty) {
          message = 'No places match "$query". Check the spelling.';
        }
      } catch (_) {
        message = 'Search failed. Check your connection and try again.';
      }
      if (!mounted || id != _requestId) return;
      setState(() {
        _results = results;
        _message = message;
        _loading = false;
      });
    });
  }

  Widget _tile(LocationModel place) {
    final isSelected = place.latitude == widget.selected.latitude &&
        place.longitude == widget.selected.longitude;

    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Material(
        color: Colors.white.withOpacity(0.08),
        borderRadius: BorderRadius.circular(16),
        child: ListTile(
          onTap: () => Navigator.pop(context, place),
          leading: const Icon(Icons.location_on, color: Colors.white70),
          title: Text(place.name, style: const TextStyle(color: Colors.white)),
          subtitle: Text(
            place.details,
            style: const TextStyle(color: Colors.white70),
          ),
          trailing: isSelected
              ? const Icon(Icons.check, color: Colors.amber)
              : null,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final showDefault = _controller.text.trim().length < 2;

    return Scaffold(
      backgroundColor: const Color(0xFF0F2027),
      appBar: AppBar(
        backgroundColor: const Color(0xFF2C5364),
        foregroundColor: Colors.white,
        title: const Text('Choose location'),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(15),
          child: Column(
            children: [
              TextField(
                controller: _controller,
                autofocus: true,
                onChanged: _onChanged,
                style: const TextStyle(color: Colors.white),
                cursorColor: Colors.white,
                decoration: InputDecoration(
                  hintText: 'Search for a city',
                  hintStyle: const TextStyle(color: Colors.white54),
                  prefixIcon: const Icon(Icons.search, color: Colors.white70),
                  filled: true,
                  fillColor: Colors.white.withOpacity(0.08),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              const SizedBox(height: 15),
              if (_loading)
                const CircularProgressIndicator(color: Colors.white),
              if (_message != null)
                Text(_message!, style: const TextStyle(color: Colors.white70)),
              Expanded(
                child: ListView(
                  children: showDefault
                      ? [_tile(LocationModel.mardan)]
                      : _results.map(_tile).toList(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
