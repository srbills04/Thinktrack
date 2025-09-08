import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';

import '../models/trade.dart';
import '../models/group.dart';

/// Estado central de la aplicación usando [ChangeNotifier].
class AppState extends ChangeNotifier {
  final _uuid = const Uuid();

  ThemeMode themeMode = ThemeMode.dark;
  final List<Trade> trades = [];

  // Grupos de ejemplo
  final List<Group> groups = [
    Group(id: '1', name: 'Forex Beginners', description: 'Intro to FX'),
    Group(id: '2', name: 'Advanced Strategies Group'),
  ];

  // Mensajes de chat en memoria por grupo
  final Map<String, List<Message>> messages = {
    '1': [
      Message(user: 'Alice', text: 'Welcome to Forex!', timestamp: DateTime.now()),
    ],
    '2': [],
  };

  // Tareas de ejemplo por grupo
  final Map<String, List<Task>> tasks = {
    '1': [Task(title: 'Watch tutorial X'), Task(title: 'Complete trading quiz Y')],
    '2': [Task(title: 'Backtest 5 strategies')],
  };

  // Campos para credenciales de MetaTrader
  String? mtAccount;
  String? mtServer;
  String? mtInvestorPassword;

  /// Cambia entre tema claro y oscuro.
  void toggleTheme() {
    themeMode = themeMode == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
    notifyListeners();
  }

  /// Añade una nueva operación desde el formulario.
  void addTrade(Trade trade) {
    trades.add(trade);
    notifyListeners();
  }

  /// Ayuda a crear una operación con un nuevo id.
  Trade createTrade({
    required String instrument,
    required double entryPrice,
    required double exitPrice,
    required double positionSize,
    double? rr,
    String? emotionBefore,
    String? emotionDuring,
    String? emotionAfter,
    String? notes,
    String? imagePath,
  }) {
    return Trade(
      id: _uuid.v4(),
      instrument: instrument,
      entryPrice: entryPrice,
      exitPrice: exitPrice,
      positionSize: positionSize,
      rr: rr,
      emotionBefore: emotionBefore,
      emotionDuring: emotionDuring,
      emotionAfter: emotionAfter,
      notes: notes,
      imagePath: imagePath,
    );
  }

  /// Añade un mensaje de chat a un grupo.
  void sendMessage(String groupId, String user, String text) {
    messages.putIfAbsent(groupId, () => []);
    messages[groupId]!.add(Message(user: user, text: text, timestamp: DateTime.now()));
    notifyListeners();
  }

  /// Alterna el estado de completado de una [task] dentro de [groupId].
  void toggleTask(String groupId, Task task, bool value) {
    final groupTasks = tasks[groupId];
    if (groupTasks == null) return;
    final index = groupTasks.indexOf(task);
    if (index == -1) return;
    groupTasks[index].completed = value;
    notifyListeners();
  }
}
