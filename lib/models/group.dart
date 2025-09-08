/// Modelo que representa un grupo o clase de la academia.
class Group {
  Group({
    required this.id,
    required this.name,
    this.description,
  });

  final String id;
  final String name;
  final String? description;
}

/// Mensaje sencillo para el chat del grupo.
class Message {
  Message({required this.user, required this.text, required this.timestamp});

  final String user;
  final String text;
  final DateTime timestamp;
}

/// Tarea asignada dentro de un grupo.
class Task {
  Task({required this.title, this.completed = false});

  final String title;
  bool completed;
}
