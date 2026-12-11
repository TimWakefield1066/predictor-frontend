import 'dart:convert';

import 'package:http/http.dart' as http;

class PredictionService {
  Future<void> savePrediction(
    int fixtureId,
    int homeGoals,
    int awayGoals,
  ) async {
    await http.post(
      Uri.parse(
        'http://127.0.0.1:8000/predictions',
      ),
      headers: {
        'Content-Type': 'application/json',
      },
      body: jsonEncode({
        'fixtureId': fixtureId,
        'homeGoals': homeGoals,
        'awayGoals': awayGoals,
      }),
    );
  }

  Future<List<dynamic>> getPredictions() async {
    final response = await http.get(
      Uri.parse(
        'http://127.0.0.1:8000/predictions',
      ),
    );

    return jsonDecode(response.body);
  }
}