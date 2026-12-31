import 'package:flutter/material.dart';
import 'services/prediction_service.dart';
import 'services/auth_service.dart';

class PredictionPage extends StatefulWidget {
  final String fixtureId;
  final String homeTeam;
  final String awayTeam;

  const PredictionPage({
    super.key,
    required this.fixtureId,
    required this.homeTeam,
    required this.awayTeam,
  });

  @override
  State<PredictionPage> createState() => _PredictionPageState();
}

class _PredictionPageState extends State<PredictionPage> {
  final homeGoalsController = TextEditingController();
  final awayGoalsController = TextEditingController();

  @override
  void dispose() {
    homeGoalsController.dispose();
    awayGoalsController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Prediction'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Text(
              '${widget.homeTeam} vs ${widget.awayTeam}',
              style: const TextStyle(fontSize: 24),
            ),
            const SizedBox(height: 20),

            TextField(
              controller: homeGoalsController,
              decoration: const InputDecoration(
                labelText: 'Home Goals',
              ),
              keyboardType: TextInputType.number,
            ),

            const SizedBox(height: 12),

            TextField(
              controller: awayGoalsController,
              decoration: const InputDecoration(
                labelText: 'Away Goals',
              ),
              keyboardType: TextInputType.number,
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () async {

                if (!AuthService.instance.isAuthenticated) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text(
                        'Please sign in before saving a prediction.',
                      ),
                    ),
                  );
                  return;
                }

                final homeGoals =
                    int.tryParse(homeGoalsController.text);

                final awayGoals =
                    int.tryParse(awayGoalsController.text);

                if (homeGoals == null ||
                    awayGoals == null) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text(
                        'Please enter valid scores',
                      ),
                    ),
                  );
                  return;
                }

                final predictionService =
                    PredictionService();

                await predictionService.savePrediction(
                  widget.fixtureId,
                  homeGoals,
                  awayGoals,
                );

                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      'Prediction saved: '
                      '$homeGoals-$awayGoals',
                    ),
                  ),
                );
              },
              child: const Text('Save Prediction'),
            ),
          ],
        ),
      ),
    );
  }
}