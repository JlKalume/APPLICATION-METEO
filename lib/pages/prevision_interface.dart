import 'package:flutter/material.dart';
import '../services/weather_service.dart';
import '../widgets/donnees_meteo_widget.dart';

class PrevisionInterface extends StatefulWidget {
  const PrevisionInterface({super.key});

  @override
  State<PrevisionInterface> createState() => _PrevisionInterfaceState();
}

class _PrevisionInterfaceState extends State<PrevisionInterface> {
  final WeatherService service = WeatherService();
  final TextEditingController _controllerVille = TextEditingController();
  bool _isLoading = false;
  Map<String, dynamic>? _donneesMeteo;

  Future<void> _recupererDonnees() async {
    FocusScope.of(context).unfocus(); // Ferme le clavier
    final ville = _controllerVille.text.trim();
    if (ville.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Veuillez entrer le nom d'une ville.")),
      );
      return;
    }

    setState(() => _isLoading = true);
    final data = await service.fetchWeatherByCity(ville);

    setState(() {
      _donneesMeteo = data;
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text("🌤️ Météo en direct"),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF2196F3), Color(0xFF90CAF9)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        padding: const EdgeInsets.fromLTRB(16, 100, 16, 16),
        child: Column(
          children: [
            TextField(
              controller: _controllerVille,
              style: const TextStyle(color: Colors.white),
              decoration: InputDecoration(
                labelText: "Entrez une ville",
                labelStyle: const TextStyle(color: Colors.white),
                filled: true,
                fillColor: Colors.white.withOpacity(0.2),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: _recupererDonnees,
                icon: const Icon(Icons.cloud_outlined),
                label: const Text("Obtenir la météo"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: Colors.blue,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  textStyle: const TextStyle(fontSize: 16),
                ),
              ),
            ),
            const SizedBox(height: 24),
            if (_isLoading)
              const CircularProgressIndicator(color: Colors.white)
            else if (_donneesMeteo != null)
              DonneesMeteoWidget(donneesMeteo: _donneesMeteo!)
            else
              const Text(
                "Aucune donnée météo disponible.",
                style: TextStyle(color: Colors.white70),
              ),
          ],
        ),
      ),
    );
  }
}
