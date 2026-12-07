import '../models/fixture.dart';

class FixtureService {

  List<Fixture> getFixtures() {
    return [
      Fixture(
        id: 1,
        homeTeam: 'Arsenal',
        awayTeam: 'Liverpool',
      ),
      Fixture(
        id: 2,
        homeTeam: 'Chelsea',
        awayTeam: 'Spurs',
      ),
    ];
  }
}