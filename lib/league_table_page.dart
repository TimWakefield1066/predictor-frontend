import 'package:flutter/material.dart';

import 'models/league_table_entry.dart';
import 'services/league_table_service.dart';

class LeagueTablePage extends StatefulWidget {
  const LeagueTablePage({super.key});

  @override
  State<LeagueTablePage> createState() => _LeagueTablePageState();
}

class _LeagueTablePageState extends State<LeagueTablePage> {
  final LeagueTableService _service = LeagueTableService();

  late Future<List<LeagueTableEntry>> _leagueTable;

  @override
  void initState() {
    super.initState();
    _loadLeagueTable();
  }

  void _loadLeagueTable() {
    _leagueTable = _service.getLeagueTable();
  }

  void _refresh() {
    setState(() {
      _loadLeagueTable();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('League Table'),
        actions: [
          IconButton(
            tooltip: 'Refresh',
            icon: const Icon(Icons.refresh),
            onPressed: _refresh,
          ),
        ],
      ),
      body: FutureBuilder<List<LeagueTableEntry>>(
        future: _leagueTable,
        builder: (context, snapshot) {
          if (snapshot.connectionState ==
              ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (snapshot.hasError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text('Error: ${snapshot.error}'),
                    const SizedBox(height: 12),
                    ElevatedButton(
                      onPressed: _refresh,
                      child: const Text('Retry'),
                    ),
                  ],
                ),
              ),
            );
          }

          final entries = snapshot.data ?? [];

          if (entries.isEmpty) {
            return const Center(
              child: Text('No league members found.'),
            );
          }

          final leagues = <String, List<LeagueTableEntry>>{};

          for (final entry in entries) {
            leagues.putIfAbsent(entry.leagueId, () => []);
            leagues[entry.leagueId]!.add(entry);
          }

          final leagueIds = leagues.keys.toList();

          return ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: leagueIds.length,
            itemBuilder: (context, leagueIndex) {
              final leagueId = leagueIds[leagueIndex];
              final players = leagues[leagueId]!;

              players.sort((a, b) {
                final rank = a.position.compareTo(b.position);
                if (rank != 0) return rank;
                return a.displayName.compareTo(b.displayName);
              });

              return Card(
                margin: const EdgeInsets.only(bottom: 16),
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'League ${leagueIndex + 1}',
                        style: Theme.of(context)
                            .textTheme
                            .titleLarge,
                      ),
                      const SizedBox(height: 12),
                      const Row(
                        children: [
                          SizedBox(
                            width: 40,
                            child: Text('Pos'),
                          ),
                          Expanded(
                            child: Text('Player'),
                          ),
                          SizedBox(
                            width: 55,
                            child: Text(
                              'Played',
                              textAlign: TextAlign.center,
                            ),
                          ),
                          SizedBox(
                            width: 55,
                            child: Text(
                              'Points',
                              textAlign: TextAlign.end,
                            ),
                          ),
                        ],
                      ),
                      const Divider(),
                      ...players.map(
                        (player) => Padding(
                          padding: const EdgeInsets.symmetric(
                            vertical: 10,
                          ),
                          child: Row(
                            children: [
                              SizedBox(
                                width: 40,
                                child: Text(
                                  '${player.position}',
                                ),
                              ),
                              Expanded(
                                child: Text(
                                  player.displayName,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              SizedBox(
                                width: 55,
                                child: Text(
                                  '${player.played}',
                                  textAlign: TextAlign.center,
                                ),
                              ),
                              SizedBox(
                                width: 55,
                                child: Text(
                                  '${player.totalPoints}',
                                  textAlign: TextAlign.end,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}