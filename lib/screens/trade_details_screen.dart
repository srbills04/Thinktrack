import 'package:flutter/material.dart';

import '../models/trade.dart';

/// Muestra información detallada sobre una [Trade].
class TradeDetailsScreen extends StatelessWidget {
  const TradeDetailsScreen({super.key, required this.trade});

  final Trade trade;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(trade.instrument)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            Text('Entry: ${trade.entryPrice}'),
            Text('Exit: ${trade.exitPrice}'),
            Text('Size: ${trade.positionSize}'),
            Text('R/R: ${trade.rr ?? '-'}'),
            Text('Profit: ${trade.profit.toStringAsFixed(2)}'),
            Text('Emotion Before: ${trade.emotionBefore ?? ''}'),
            Text('Emotion During: ${trade.emotionDuring ?? ''}'),
            Text('Emotion After: ${trade.emotionAfter ?? ''}'),
            Text('Notes: ${trade.notes ?? ''}'),
            const SizedBox(height: 8),
            if (trade.imageFile != null)
              Image.file(trade.imageFile!),
          ],
        ),
      ),
    );
  }
}
