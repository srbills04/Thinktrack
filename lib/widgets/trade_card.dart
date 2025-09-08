import 'package:flutter/material.dart';

import '../models/trade.dart';

/// Card widget showing a brief summary of a [Trade].
class TradeCard extends StatelessWidget {
  const TradeCard({super.key, required this.trade, this.onTap});

  final Trade trade;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        title: Text(trade.instrument),
        subtitle: Text('P/L: ${trade.profit.toStringAsFixed(2)}'),
        onTap: onTap,
      ),
    );
  }
}
