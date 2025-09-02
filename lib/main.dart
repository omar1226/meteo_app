import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'api/rest_client.dart';
import 'providers/weather_provider.dart';
import 'screens/home_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MeteoApp());
}

class MeteoApp extends StatelessWidget {
  const MeteoApp({super.key});

  @override
  Widget build(BuildContext context) {
    final dio = createDio();
    final client = RestClient(dio);

    // ⚠️ Mets ta clé OpenWeather ici
    const openWeatherApiKey = "5c3f17588eacdaf13185c7b3567554ae";


    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => WeatherProvider(client: client, apiKey: openWeatherApiKey),
        ),
      ],
      child: MaterialApp(
        title: 'Météo Sénégal',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF1565C0)),
          useMaterial3: true,
          brightness: Brightness.light,
        ),
        darkTheme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF90CAF9), brightness: Brightness.dark),
          useMaterial3: true,
          brightness: Brightness.dark,
        ),
        themeMode: ThemeMode.system, // 🌞/🌙 auto
        home: const HomeScreen(),
      ),
    );
  }
}

