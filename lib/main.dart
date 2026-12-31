import 'package:flutter/material.dart';

import 'models/fixture.dart';
import 'services/fixture_service.dart';

import 'prediction_page.dart';
import 'my_predictions_page.dart';
import 'league_table_page.dart';
import 'services/auth_service.dart';


Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await AuthService.instance.initialise();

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

class FixturesPage extends StatefulWidget {
  const FixturesPage({super.key});

  @override
  State<FixturesPage> createState() => _FixturesPageState();
}

class _FixturesPageState extends State<FixturesPage> {
  @override
  Widget build(BuildContext context) {
    final fixtureService = FixtureService();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Football Predictor'),
        actions: [
          IconButton(
            tooltip: AuthService.instance.isAuthenticated
                ? 'Sign Out'
                : 'Sign In',
            icon: Icon(
              AuthService.instance.isAuthenticated
                  ? Icons.logout
                  : Icons.login,
            ),
            onPressed: () async {
              try {
                if (AuthService.instance.isAuthenticated) {
                  await AuthService.instance.signOut();
                } else {
                  await AuthService.instance.signIn();
                }

                if (!mounted) return;

                setState(() {});
              } catch (e) {
                debugPrint('Authentication error: $e');
              }
            },
          ),
          IconButton(
            tooltip: 'League Table',
            icon: const Icon(Icons.leaderboard),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      const LeagueTablePage(),
                ),
              );
            },
          ),
          IconButton(
            tooltip: 'My Predictions',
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
      body: FutureBuilder<List<Fixture>>(
        future: fixtureService.getFixtures(),
        builder: (context, snapshot) {
          if (snapshot.connectionState ==
              ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (snapshot.hasError) {
            return Center(
              child: Text(
                'Error: ${snapshot.error}',
              ),
            );
          }

          final fixtures = snapshot.data ?? [];

          return ListView.builder(
            itemCount: fixtures.length,
            itemBuilder: (context, index) {
              final fixture = fixtures[index];

              return Card(
                margin: const EdgeInsets.all(8),
                child: ListTile(
                  title: Text(
                    '${fixture.homeTeam} vs ${fixture.awayTeam}',
                  ),
                  trailing:
                      const Icon(Icons.chevron_right),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                        PredictionPage(
                          fixtureId: fixture.fixtureId,
                          homeTeam: fixture.homeTeam,
                          awayTeam: fixture.awayTeam,
                        ),
                      ),
                    );
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}