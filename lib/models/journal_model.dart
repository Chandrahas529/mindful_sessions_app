class JournalModel {
  int? id;
  String title;
  String mood;
  String note;
  String date;

  JournalModel({
    this.id,
    required this.title,
    required this.mood,
    required this.note,
    required this.date,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'mood': mood,
      'note': note,
      'date': date,
    };
  }

  factory JournalModel.fromMap(Map<String, dynamic> map) {
    return JournalModel(
      id: map['id'],
      title: map['title'],
      mood: map['mood'],
      note: map['note'],
      date: map['date'],
    );
  }
}