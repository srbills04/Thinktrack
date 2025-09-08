import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../models/group.dart';
import '../../providers/app_state.dart';

/// Pantalla de detalle para un [Group] de la academia.
class GroupDetailScreen extends StatelessWidget {
  const GroupDetailScreen({super.key, required this.group});

  final Group group;

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: Text(group.name),
          bottom: const TabBar(
            tabs: [
              Tab(text: 'Chat'),
              Tab(text: 'Tasks'),
              Tab(text: 'Ranking'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _ChatTab(groupId: group.id),
            _TasksTab(groupId: group.id),
            const _RankingTab(),
          ],
        ),
      ),
    );
  }
}

class _ChatTab extends StatefulWidget {
  const _ChatTab({required this.groupId});
  final String groupId;

  @override
  State<_ChatTab> createState() => _ChatTabState();
}

class _ChatTabState extends State<_ChatTab> {
  final _ctrl = TextEditingController();

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final messages = context.watch<AppState>().messages[widget.groupId] ?? [];
    return Column(
      children: [
        Expanded(
          child: ListView.builder(
            itemCount: messages.length,
            itemBuilder: (context, i) {
              final m = messages[i];
              return ListTile(
                title: Text(m.user),
                subtitle: Text(m.text),
              );
            },
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(8),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _ctrl,
                  decoration: const InputDecoration(hintText: 'Message'),
                ),
              ),
              IconButton(
                icon: const Icon(Icons.send),
                onPressed: () {
                  if (_ctrl.text.isNotEmpty) {
                    context.read<AppState>().sendMessage(widget.groupId, 'You', _ctrl.text);
                    _ctrl.clear();
                  }
                },
              )
            ],
          ),
        ),
      ],
    );
  }
}

class _TasksTab extends StatelessWidget {
  const _TasksTab({required this.groupId});
  final String groupId;

  @override
  Widget build(BuildContext context) {
    final tasks = context.watch<AppState>().tasks[groupId] ?? [];
    return ListView.builder(
      itemCount: tasks.length,
      itemBuilder: (context, i) {
        final task = tasks[i];
        return CheckboxListTile(
          title: Text(task.title),
          value: task.completed,
          onChanged: (v) =>
              context.read<AppState>().toggleTask(groupId, task, v ?? false),
        );
      },
    );
  }
}

class _RankingTab extends StatelessWidget {
  const _RankingTab();

  @override
  Widget build(BuildContext context) {
    // Datos de ranking de ejemplo
    const ranking = [
      '1. UserA – 15% gain, 200 pts',
      '2. UserB – 10% gain, 150 pts',
      '3. UserC – 5% gain, 100 pts',
    ];
    return ListView(
      children: ranking.map((e) => ListTile(title: Text(e))).toList(),
    );
  }
}
