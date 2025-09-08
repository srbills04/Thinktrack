import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import 'models/trade.dart';
import 'providers/app_state.dart';
import 'screens/dashboard_screen.dart';
import 'screens/trade_entry_screen.dart';
import 'screens/trade_details_screen.dart';
import 'screens/statistics_screen.dart';
import 'screens/emotional_diary_screen.dart';
import 'screens/academy/group_list_screen.dart';
import 'screens/academy/group_detail_screen.dart';
import 'screens/settings_screen.dart';
import 'screens/not_found_screen.dart';

void main() {
  runApp(const ThinkTrackApp());
}

class ThinkTrackApp extends StatelessWidget {
  const ThinkTrackApp({super.key});

  @override
  Widget build(BuildContext context) {
    final router = GoRouter(
      routes: [
        GoRoute(
          path: '/',
          builder: (context, state) => const DashboardScreen(),
          routes: [
            GoRoute(
              path: 'new_trade',
              builder: (context, state) => const TradeEntryScreen(),
            ),
            GoRoute(
              path: 'trade/:id',
              builder: (context, state) {
                final id = state.params['id']!;
                Trade? trade;
                try {
                  trade = context.read<AppState>().trades.firstWhere(
                        (t) => t.id == id,
                      );
                } catch (_) {
                  trade = null;
                }
                return trade == null
                    ? const NotFoundScreen()
                    : TradeDetailsScreen(trade: trade);
              },
            ),
            GoRoute(
              path: 'stats',
              builder: (context, state) => const StatisticsScreen(),
            ),
            GoRoute(
              path: 'diary',
              builder: (context, state) => const EmotionalDiaryScreen(),
            ),
            GoRoute(
              path: 'academy',
              builder: (context, state) => const GroupListScreen(),
              routes: [
                GoRoute(
                  path: 'group/:id',
                  builder: (context, state) {
                    final id = state.params['id']!;
                    Group? group;
                    try {
                      group = context.read<AppState>().groups.firstWhere(
                            (g) => g.id == id,
                          );
                    } catch (_) {
                      group = null;
                    }
                    return group == null
                        ? const NotFoundScreen()
                        : GroupDetailScreen(group: group);
                  },
                ),
              ],
            ),
            GoRoute(
              path: 'settings',
              builder: (context, state) => const SettingsScreen(),
            ),
          ],
        ),
      ],
    );

    return ChangeNotifierProvider(
      create: (_) => AppState(),
      child: Consumer<AppState>(
        builder: (context, app, _) => MaterialApp.router(
          title: 'ThinkTrack',
          themeMode: app.themeMode,
          theme: ThemeData.light().copyWith(
            colorScheme: ColorScheme.fromSeed(seedColor: Colors.purple),
          ),
          darkTheme: ThemeData.dark().copyWith(
            colorScheme: ColorScheme.fromSeed(
              seedColor: Colors.purple,
              brightness: Brightness.dark,
            ),
          ),
          routerConfig: router,
        ),
      ),
    );
  }
}
