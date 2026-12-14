class MoodEntry {
  const MoodEntry({
    required this.id,
    required this.date,
    required this.moodId,
    required this.moodLabel,
    required this.moodEmoji,
    required this.situations,
    required this.note,
    required this.isSample,
  });

  final String id;
  final String date;
  final int moodId;
  final String moodLabel;
  final String moodEmoji;
  final List<String> situations;
  final String note;
  final bool isSample;

  factory MoodEntry.fromJson(Map<String, dynamic> json) {
    return MoodEntry(
      id: '${json['id']}',
      date: json['date'].toString(),
      moodId: json['moodId'] as int,
      moodLabel: json['moodLabel'].toString(),
      moodEmoji: json['moodEmoji'].toString(),
      situations: (json['situations'] as List<dynamic>? ?? const [])
          .map((item) => item.toString())
          .toList(growable: false),
      note: json['note'] as String? ?? '',
      isSample: json['isSample'] as bool? ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'date': date,
      'moodId': moodId,
      'moodLabel': moodLabel,
      'moodEmoji': moodEmoji,
      'situations': situations,
      'note': note,
      'isSample': isSample,
    };
  }

  Map<String, dynamic> toCreateJson() {
    return {
      'date': date,
      'moodId': moodId,
      'moodLabel': moodLabel,
      'moodEmoji': moodEmoji,
      'situations': situations,
      'note': note,
      'isSample': false,
    };
  }

  Map<String, dynamic> toUpdateJson() {
    return {
      'moodId': moodId,
      'moodLabel': moodLabel,
      'moodEmoji': moodEmoji,
      'situations': situations,
      'note': note,
    };
  }

  MoodEntry copyWith({
    String? id,
    String? date,
    int? moodId,
    String? moodLabel,
    String? moodEmoji,
    List<String>? situations,
    String? note,
    bool? isSample,
  }) {
    return MoodEntry(
      id: id ?? this.id,
      date: date ?? this.date,
      moodId: moodId ?? this.moodId,
      moodLabel: moodLabel ?? this.moodLabel,
      moodEmoji: moodEmoji ?? this.moodEmoji,
      situations: situations ?? this.situations,
      note: note ?? this.note,
      isSample: isSample ?? this.isSample,
    );
  }
}
