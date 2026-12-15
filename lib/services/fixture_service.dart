import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/fixture.dart';

class FixtureService {
  Future<List<Fixture>> getFixtures() async {

    final response = await http.get(
      Uri.parse(
        'https://app-predictor-sbx-api-podzn.azurewebsites.net/fixtures',
      ),
    );

    final json =
        jsonDecode(response.body) as List;

    return json
        .map(
          (x) => Fixture.fromJson(x),
        )
        .toList();
  }
}
