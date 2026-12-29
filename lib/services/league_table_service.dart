import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/league_table_entry.dart';

class LeagueTableService {
  static const String baseUrl =
      'https://app-predictor-sbx-api-podzn.azurewebsites.net';

  Future<List<LeagueTableEntry>> getLeagueTable() async {
    final response = await http.get(
      Uri.parse('$baseUrl/league-table'),
    );

    if (response.statusCode != 200) {
      throw Exception(
        'Failed to load league table: '
        '${response.statusCode}',
      );
    }

    final data = jsonDecode(response.body) as List<dynamic>;

    return data
        .map(
          (item) => LeagueTableEntry.fromJson(
            item as Map<String, dynamic>,
          ),
        )
        .toList();
  }
}