class LeagueTableEntry {
  final String leagueId;
  final String userId;
  final String displayName;
  final int played;
  final int totalPoints;
  final int position;

  const LeagueTableEntry({
    required this.leagueId,
    required this.userId,
    required this.displayName,
    required this.played,
    required this.totalPoints,
    required this.position,
  });

  factory LeagueTableEntry.fromJson(
    Map<String, dynamic> json,
  ) {
    return LeagueTableEntry(
      leagueId: json['leagueId'] as String,
      userId: json['userId'] as String,
      displayName: json['displayName'] as String,
      played: json['played'] as int,
      totalPoints: json['totalPoints'] as int,
      position: json['position'] as int,
    );
  }
}