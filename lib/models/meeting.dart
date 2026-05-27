class Meeting {
  final String id;
  final String language;
  final String date;
  final String timeSlot;
  final String topic;
  final List<String> tutorNames;
  final List<String> tutorAvatars;
  final bool isPending;
  final bool isRated;

  Meeting({
    required this.id,
    required this.language,
    required this.date,
    required this.timeSlot,
    required this.topic,
    required this.tutorNames,
    required this.tutorAvatars,
    this.isPending = true,
    this.isRated = false,
  });

  Meeting copyWith({
    String? id,
    String? language,
    String? date,
    String? timeSlot,
    String? topic,
    List<String>? tutorNames,
    List<String>? tutorAvatars,
    bool? isPending,
    bool? isRated,
  }) {
    return Meeting(
      id: id ?? this.id,
      language: language ?? this.language,
      date: date ?? this.date,
      timeSlot: timeSlot ?? this.timeSlot,
      topic: topic ?? this.topic,
      tutorNames: tutorNames ?? this.tutorNames,
      tutorAvatars: tutorAvatars ?? this.tutorAvatars,
      isPending: isPending ?? this.isPending,
      isRated: isRated ?? this.isRated,
    );
  }
}
