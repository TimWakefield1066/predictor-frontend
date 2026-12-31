import 'dart:convert';
import 'auth_service.dart';
import 'package:http/http.dart' as http;

class PredictionService {
  Future<void> savePrediction(
    String fixtureId,
    int homeGoals,
    int awayGoals,
  ) async {
    final accessToken = await AuthService.instance.getAccessToken();

    if (accessToken == null || accessToken.isEmpty) {
      throw Exception('Not authenticated');
    }

    await http.post(
      Uri.parse(
        'https://app-predictor-sbx-api-podzn.azurewebsites.net/predictions',
      ),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $accessToken',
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