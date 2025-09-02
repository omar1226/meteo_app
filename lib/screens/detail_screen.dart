import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../models/weather.dart';

class DetailScreen extends StatelessWidget {
  final String cityName;
  final double lat;
  final double lon;
  final WeatherResponse weather;

  const DetailScreen({
    super.key,
    required this.cityName,
    required this.lat,
    required this.lon,
    required this.weather,
  });

  @override
  Widget build(BuildContext context) {
    final pos = LatLng(lat, lon);
    return Scaffold(
      appBar: AppBar(title: Text("Détails – $cityName")),
      body: Column(
        children: [
          _info(context),
          Expanded(
            child: GoogleMap(
              initialCameraPosition: CameraPosition(target: pos, zoom: 12),
              markers: {
                Marker(
                  markerId: const MarkerId("city"),
                  position: pos,
                  infoWindow: InfoWindow(title: cityName),
                ),
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _info(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Wrap(
        spacing: 24,
        runSpacing: 8,
        children: [
          _chip(context, "Temp.", "${weather.main.temp.toStringAsFixed(1)} °C", Icons.thermostat),
          _chip(context, "Ressentie", "${weather.main.feelsLike.toStringAsFixed(1)} °C", Icons.device_thermostat),
          _chip(context, "Humidité", "${weather.main.humidity} %", Icons.water_drop),
          _chip(context, "Vent", "${weather.wind.speed.toStringAsFixed(1)} m/s", Icons.air),
          _chip(context, "Ciel", weather.weather.first.description, Icons.cloud),
        ],
      ),
    );
  }

  Widget _chip(BuildContext context, String label, String value, IconData icon) {
    return Chip(
      avatar: Icon(icon),
      label: Text("$label: $value"),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
    );
  }
}
