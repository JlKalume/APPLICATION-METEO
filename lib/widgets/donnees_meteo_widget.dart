import 'package:flutter/material.dart';

class DonneesMeteoWidget extends StatelessWidget {
  final Map<String, dynamic> donneesMeteo;

  const DonneesMeteoWidget({super.key, required this.donneesMeteo});

  @override
  Widget build(BuildContext context) {
    final ville = donneesMeteo['name'];
    final temp = donneesMeteo['main']['temp'];
    final description = donneesMeteo['weather'][0]['description'];
    final icon = donneesMeteo['weather'][0]['icon'];

    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Text(ville, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Image.network("https://openweathermap.org/img/wn/$icon@2x.png"),
            Text("$temp°C", style: const TextStyle(fontSize: 32)),
            Text(description, style: const TextStyle(fontSize: 16)),
          ],
        ),
      ),
    );
  }
}
