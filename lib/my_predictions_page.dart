import 'package:flutter/material.dart';

import 'services/prediction_service.dart';

class MyPredictionsPage extends StatelessWidget {
  const MyPredictionsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final predictionService =
        PredictionService();

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Predictions'),
      ),
      body: FutureBuilder<List<dynamic>>(
        future:
            predictionService.getPredictions(),
        builder: (context, snapshot) {

          if (snapshot.connectionState ==
              ConnectionState.waiting) {
            return const Center(
              child:
                  CircularProgressIndicator(),
            );
          }

          if (snapshot.hasError) {
            return Center(
              child: Text(
                snapshot.error.toString(),
              ),
            );
          }

          final predictions =
              snapshot.data ?? [];

          return ListView.builder(
            itemCount: predictions.length,
            itemBuilder: (context, index) {

              final prediction =
                  predictions[index];

              return ListTile(
                title: Text(
                  'Fixture ${prediction["homeTeam"]} vs ${prediction["awayTeam"]}',
                ),
                subtitle: Text(
                  '${prediction["homeGoals"]}'
                  '-'
                  '${prediction["awayGoals"]}',
                ),
              );
            },
          );
        },
      ),
    );
  }
}