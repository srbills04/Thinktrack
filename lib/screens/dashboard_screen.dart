import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../providers/app_state.dart';
import '../widgets/trade_card.dart';

/// Panel que muestra operaciones recientes y estadísticas rápidas.
class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final trades = context.watch<AppState>().trades.reversed.take(5).toList();
    final profit = trades.fold<double>(0, (p, t) => p + t.profit);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard'),
        actions: [
          IconButton(
            icon: const Icon(Icons.bar_chart),
            onPressed: () => context.go('/stats'),
          ),
          IconButton(
            icon: const Icon(Icons.menu_book),
            onPressed: () => context.go('/diary'),
          ),
          IconButton(
            icon: const Icon(Icons.school),
            onPressed: () => context.go('/academy'),
          ),
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () => context.go('/settings'),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.go('/new_trade'),
        child: const Icon(Icons.add),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Recent Profit: \$${profit.toStringAsFixed(2)}'),
            const SizedBox(height: 16),
            Expanded(
              child: ListView.builder(
                itemCount: trades.length,
                itemBuilder: (context, index) {
                  final trade = trades[index];
                  return TradeCard(
                    trade: trade,
                    onTap: () => context.go('/trade/${trade.id}'),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
