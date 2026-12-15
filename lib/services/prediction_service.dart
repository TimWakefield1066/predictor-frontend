import 'dart:convert';

import 'package:http/http.dart' as http;

class PredictionService {
  Future<void> savePrediction(
    String fixtureId,
    int homeGoals,
    int awayGoals,
  ) async {
    await http.post(
      Uri.parse(
        'https://app-predictor-sbx-api-podzn.azurewebsites.net/predictions',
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
        'https://app-predictor-sbx-api-podzn.azurewebsites.net/predictions',
      ),
    );

    return jsonDecode(response.body);
  }
}