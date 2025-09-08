/// Model representing an academy group or class.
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

/// A simple message for the group chat.
class Message {
  Message({required this.user, required this.text, required this.timestamp});

  final String user;
  final String text;
  final DateTime timestamp;
}

/// A task assigned within a group.
class Task {
  Task({required this.title, this.completed = false});

  final String title;
  bool completed;
}
