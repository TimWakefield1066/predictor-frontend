import 'package:flutter/material.dart';
import 'services/prediction_service.dart';

class MyPredictionsPage extends StatelessWidget {
  const MyPredictionsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Predictions'),
      ),
      body: ListView.builder(
        itemCount: PredictionService.predictions.length,
        itemBuilder: (context, index) {
          return ListTile(
            title: Text(
              PredictionService.predictions[index],
            ),
          );
        },
      ),
    );
  }
}