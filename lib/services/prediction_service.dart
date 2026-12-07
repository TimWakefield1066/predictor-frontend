class PredictionService {
  static final List<String> predictions = [];

  Future<void> savePrediction(
    int fixtureId,
    int homeGoals,
    int awayGoals,
  ) async {

    final prediction =
        'Fixture $fixtureId : $homeGoals-$awayGoals';

    predictions.add(prediction);

    print(prediction);

    print('All Predictions:');
    print(predictions);
  }
}