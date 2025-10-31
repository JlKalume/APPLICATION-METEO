import 'dart:convert';
import 'package:http/http.dart' as http;

class WeatherService {
  final String apiKey = ''; // Remplace par ta vraie clé

  Future<Map<String, dynamic>?> fetchWeatherByCity(String city) async {
    final url = Uri.parse(
      'https://api.openweathermap.org/data/2.5/weather?q=$city&units=metric&lang=fr&appid=$apiKey',
    );

    final response = await http.get(url);
    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else {
      print("Erreur ${response.statusCode} : ${response.body}");
      return null;
    }
  }
}
