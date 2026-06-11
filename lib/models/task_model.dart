class PixelTask {
  final String id;
  final String title;
  final String? time;
  final bool isFixed;
  bool isCompleted;
  final String icon; // For the fixed quests

  PixelTask({
    required this.id,
    required this.title,
    this.time,
    this.isFixed = false,
    this.isCompleted = false,
    this.icon = '',
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'time': time,
      'isFixed': isFixed ? 1 : 0,
      'isCompleted': isCompleted ? 1 : 0,
      'icon': icon,
    };
  }
}
