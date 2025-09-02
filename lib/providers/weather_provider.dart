import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:intl/intl.dart';
import '../api/rest_client.dart';
import '../data/cities.dart';
import '../models/weather.dart';

enum LoadState { idle, loading, done, error }

class WeatherProvider extends ChangeNotifier {
  final RestClient client;
  final String apiKey; // OpenWeatherMap key
  LoadState state = LoadState.idle;

  double progress = 0.0;
  String rotatingMessage = "Nous téléchargeons les données…";
  Timer? _progressTimer;
  Timer? _messageTimer;
  int _fetched = 0;

  // Résultats par ville (même ordre que cities)
  final Map<String, WeatherResponse> results = {};
  String? errorMessage;

  WeatherProvider({required this.client, required this.apiKey});

  static const _messages = [
    "Nous téléchargeons les données…",
    "C’est presque fini…",
    "Plus que quelques secondes avant d’avoir le résultat…",
  ];

  Future<void> startSequence() async {
    reset();
    state = LoadState.loading;
    notifyListeners();

    // timer messages
    int m = 0;
    _messageTimer = Timer.periodic(const Duration(seconds: 2), (_) {
      rotatingMessage = _messages[m % _messages.length];
      m++;
      notifyListeners();
    });

    // jauge auto
    _progressTimer = Timer.periodic(const Duration(milliseconds: 200), (t) {
      if (progress < 1.0) {
        progress = (progress + 0.04).clamp(0.0, 1.0); // ~5s
        notifyListeners();
      }
    });

    try {
      // fetch 5 villes toutes les ~1s
      for (final c in cities) {
        final data = await client.getWeather(c.lat, c.lon, apiKey);
        results[c.name] = data;
        _fetched++;
        notifyListeners();
        await Future.delayed(const Duration(seconds: 1));
      }

      // assure que progress est plein
      progress = 1.0;

      state = LoadState.done;
      _stopTimers();
      notifyListeners();
    } catch (e) {
      errorMessage = "Impossible de récupérer les données. Vérifie internet ou ta clé API.";
      state = LoadState.error;
      _stopTimers();
      notifyListeners();
    }
  }

  void reset() {
    _stopTimers();
    state = LoadState.idle;
    progress = 0.0;
    errorMessage = null;
    results.clear();
    _fetched = 0;
    rotatingMessage = _messages.first;
    notifyListeners();
  }

  void retry() => startSequence();

  String formatTemp(double t) => "${t.toStringAsFixed(1)} °C";
  String formatWind(double s) => "${s.toStringAsFixed(1)} m/s";
  String formatHum(int h) => "$h %";
  String formatTime(DateTime dt) => DateFormat('dd/MM HH:mm').format(dt);

  int get fetchedCount => _fetched;

  void _stopTimers() {
    _messageTimer?.cancel();
    _progressTimer?.cancel();
    _messageTimer = null;
    _progressTimer = null;
  }

  @override
  void dispose() {
    _stopTimers();
    super.dispose();
  }
}
