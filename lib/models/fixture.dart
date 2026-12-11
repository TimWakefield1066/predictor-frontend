class Fixture {
  final int id;
  final String homeTeam;
  final String awayTeam;

  Fixture({
    required this.id,
    required this.homeTeam,
    required this.awayTeam,
  });

  factory Fixture.fromJson(
    Map<String, dynamic> json,
  ) {
    return Fixture(
      id: json['id'],
      homeTeam: json['homeTeam'],
      awayTeam: json['awayTeam'],
    );
  }
}