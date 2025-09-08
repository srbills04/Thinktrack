import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../providers/app_state.dart';

/// Muestra una lista de grupos de la academia.
class GroupListScreen extends StatelessWidget {
  const GroupListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final groups = context.watch<AppState>().groups;
    return Scaffold(
      appBar: AppBar(title: const Text('Academy Groups')),
      body: ListView.builder(
        itemCount: groups.length,
        itemBuilder: (context, i) {
          final g = groups[i];
          return ListTile(
            title: Text(g.name),
            subtitle: Text(g.description ?? ''),
            onTap: () => context.go('/academy/group/${g.id}'),
          );
        },
      ),
    );
  }
}
