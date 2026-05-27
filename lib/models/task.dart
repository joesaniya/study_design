import 'package:flutter/material.dart';

enum TaskCategory {
  study,
  work,
  wellness,
  creative,
  personal
}

extension TaskCategoryExtension on TaskCategory {
  String get displayName {
    switch (this) {
      case TaskCategory.study:
        return 'Study';
      case TaskCategory.work:
        return 'Work';
      case TaskCategory.wellness:
        return 'Wellness';
      case TaskCategory.creative:
        return 'Creative';
      case TaskCategory.personal:
        return 'Personal';
    }
  }

  IconData get icon {
    switch (this) {
      case TaskCategory.study:
        return Icons.auto_stories_rounded;
      case TaskCategory.work:
        return Icons.business_center_rounded;
      case TaskCategory.wellness:
        return Icons.spa_rounded;
      case TaskCategory.creative:
        return Icons.palette_rounded;
      case TaskCategory.personal:
        return Icons.person_rounded;
    }
  }

  Color get color {
    switch (this) {
      case TaskCategory.study:
        return const Color(0xFFD8B4FE); // Soft Lavender
      case TaskCategory.work:
        return const Color(0xFFFDE047); // Soft yellow/gold
      case TaskCategory.wellness:
        return const Color(0xFF67E8F9); // Soft cyan
      case TaskCategory.creative:
        return const Color(0xFF86EFAC); // Soft emerald mint
      case TaskCategory.personal:
        return const Color(0xFFFCA5A5); // Soft red
    }
  }
}

class Task {
  final String id;
  final String title;
  final bool isCompleted;
  final DateTime date;
  final TaskCategory category;

  Task({
    required this.id,
    required this.title,
    this.isCompleted = false,
    required this.date,
    required this.category,
  });

  Task copyWith({
    String? id,
    String? title,
    bool? isCompleted,
    DateTime? date,
    TaskCategory? category,
  }) {
    return Task(
      id: id ?? this.id,
      title: title ?? this.title,
      isCompleted: isCompleted ?? this.isCompleted,
      date: date ?? this.date,
      category: category ?? this.category,
    );
  }
}
