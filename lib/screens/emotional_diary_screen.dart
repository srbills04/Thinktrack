import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/app_state.dart';

/// Muestra las emociones registradas para cada operación.
class EmotionalDiaryScreen extends StatelessWidget {
  const EmotionalDiaryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final trades = context.watch<AppState>().trades;
    return Scaffold(
      appBar: AppBar(title: const Text('Emotional Diary')),
      body: ListView.builder(
        itemCount: trades.length,
        itemBuilder: (context, i) {
          final t = trades[i];
          return ListTile(
            title: Text(t.instrument),
            subtitle: Text(
                'Before: ${t.emotionBefore}\nDuring: ${t.emotionDuring}\nAfter: ${t.emotionAfter}'),
          );
        },
      ),
    );
  }
}
