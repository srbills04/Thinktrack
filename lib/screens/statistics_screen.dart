import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/app_state.dart';

/// Muestra estadísticas agregadas de todas las operaciones.
class StatisticsScreen extends StatelessWidget {
  const StatisticsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final trades = context.watch<AppState>().trades;
    final total = trades.fold<double>(0, (p, t) => p + t.profit);
    final wins = trades.where((t) => t.profit > 0).length;
    final losses = trades.where((t) => t.profit <= 0).length;
    final winRate = trades.isEmpty ? 0 : wins / trades.length * 100;

    return Scaffold(
      appBar: AppBar(title: const Text('Statistics')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Trades: ${trades.length}'),
            Text('Wins: $wins / Losses: $losses'),
            Text('Win Rate: ${winRate.toStringAsFixed(1)}%'),
            Text('Total Profit: ${total.toStringAsFixed(2)}'),
            // TODO: Agregar analíticas más avanzadas o gráficos
          ],
        ),
      ),
    );
  }
}
