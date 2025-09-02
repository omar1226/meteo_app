import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/weather_provider.dart';
import '../data/cities.dart';
import 'detail_screen.dart';

class MainScreen extends StatelessWidget {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) {
        final p = Provider.of<WeatherProvider>(context, listen: false);
        // Trick: si provider n’existe pas encore au-dessus, on le récupérera via ancestor
        return p;
      },
      builder: (ctx, _) {
        final provider = Provider.of<WeatherProvider>(context);
        return Scaffold(
          appBar: AppBar(
            title: const Text("Météo – Récupération"),
          ),
          body: Padding(
            padding: const EdgeInsets.all(16),
            child: _buildBody(context, provider),
          ),
        );
      },
    );
  }

  Widget _buildBody(BuildContext context, WeatherProvider p) {
    switch (p.state) {
      case LoadState.idle:
        return _idle(context, p);
      case LoadState.loading:
        return _loading(context, p);
      case LoadState.done:
        return _done(context, p);
      case LoadState.error:
        return _error(context, p);
    }
  }

  Widget _idle(BuildContext context, WeatherProvider p) {
    return Center(
      child: FilledButton(
        onPressed: () => p.startSequence(),
        child: const Text("Lancer la récupération"),
      ),
    );
  }

  Widget _loading(BuildContext context, WeatherProvider p) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        LinearProgressIndicator(value: p.progress),
        const SizedBox(height: 12),
        Text(
          p.rotatingMessage,
          style: Theme.of(context).textTheme.bodyLarge,
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 12),
        Text(
          "Villes traitées: ${p.fetchedCount}/${cities.length}",
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 24),
        Expanded(
          child: ListView.builder(
            itemCount: cities.length,
            itemBuilder: (_, i) {
              final c = cities[i];
              final ok = p.results.containsKey(c.name);
              return ListTile(
                leading: Icon(ok ? Icons.check_circle : Icons.timelapse),
                title: Text(c.name),
                subtitle: Text(ok ? "Données reçues" : "En attente..."),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _done(BuildContext context, WeatherProvider p) {
    final rows = cities.where((c) => p.results.containsKey(c.name)).map((c) {
      final w = p.results[c.name]!;
      return DataRow(
        cells: [
          DataCell(Text(c.name)),
          DataCell(Text("${w.main.temp.toStringAsFixed(1)} °C")),
          DataCell(Text(w.weather.first.description)),
          DataCell(Text("${w.wind.speed.toStringAsFixed(1)} m/s")),
          DataCell(Text("${w.main.humidity} %")),
          DataCell(
            TextButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => DetailScreen(cityName: c.name, lat: c.lat, lon: c.lon, weather: w),
                  ),
                );
              },
              child: const Text("Détails"),
            ),
          ),
        ],
      );
    }).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        FilledButton.icon(
          onPressed: () => p.reset(), // se transforme en Recommencer
          icon: const Icon(Icons.refresh),
          label: const Text("Recommencer"),
        ),
        const SizedBox(height: 12),
        Expanded(
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: DataTable(
              columns: const [
                DataColumn(label: Text("Ville")),
                DataColumn(label: Text("Temp.")),
                DataColumn(label: Text("Météo")),
                DataColumn(label: Text("Vent")),
                DataColumn(label: Text("Hum.")),
                DataColumn(label: Text("Action")),
              ],
              rows: rows,
            ),
          ),
        ),
      ],
    );
  }

  Widget _error(BuildContext context, WeatherProvider p) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(p.errorMessage ?? "Erreur inattendue", textAlign: TextAlign.center),
          const SizedBox(height: 12),
          FilledButton.icon(
            onPressed: () => p.retry(),
            icon: const Icon(Icons.refresh),
            label: const Text("Réessayer"),
          ),
        ],
      ),
    );
  }
}
