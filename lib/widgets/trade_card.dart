import 'package:flutter/material.dart';

import '../models/trade.dart';

/// Tarjeta que muestra un resumen breve de una [Trade].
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
