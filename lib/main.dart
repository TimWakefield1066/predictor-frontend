import 'package:flutter/material.dart';
import 'models/fixture.dart';
import 'prediction_page.dart';
import 'my_predictions_page.dart';

void main() {
  runApp(const PredictorApp());
}

class PredictorApp extends StatelessWidget {
  const PredictorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Football Predictor',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const FixturesPage(),
    );
  }
}

class FixturesPage extends StatelessWidget {
  const FixturesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final fixtures = [
      Fixture(
        id: 1,
        homeTeam: 'Arsenal',
        awayTeam: 'Liverpool',
      ),
      Fixture(
        id: 2,
        homeTeam: 'Chelsea',
        awayTeam: 'Tottenham',
      ),
      Fixture(
        id: 3,
        homeTeam: 'Manchester City',
        awayTeam: 'Newcastle',
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Football Predictor'),
        actions: [
          IconButton(
            icon: const Icon(Icons.list),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      const MyPredictionsPage(),
                ),
              );
            },
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: fixtures.length,
        itemBuilder: (context, index) {
          final fixture = fixtures[index];

          return Card(
            margin: const EdgeInsets.all(8),
            child: ListTile(
              title: Text(
                '${fixture.homeTeam} vs ${fixture.awayTeam}',
              ),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {
                print(
                  'Fixture clicked: ${fixture.id}',
                );

                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => PredictionPage(
                      fixtureId: fixture.id,
                      homeTeam: fixture.homeTeam,
                      awayTeam: fixture.awayTeam,
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
