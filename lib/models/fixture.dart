class Fixture {
  final String fixtureId;
  final String homeTeam;
  final String awayTeam;
  final DateTime kickOffUtc;
  final String status;

  Fixture({
    required this.fixtureId,
    required this.homeTeam,
    required this.awayTeam,
    required this.kickOffUtc,
    required this.status,
  });

  factory Fixture.fromJson(
    Map<String, dynamic> json,
  ) {
    return Fixture(
      fixtureId: json['fixtureId'],
      homeTeam: json['homeTeam'],
      awayTeam: json['awayTeam'],
      kickOffUtc: DateTime.parse(
        json['kickOffUtc'],
      ),
      status: json['status'],
    );
  }
}