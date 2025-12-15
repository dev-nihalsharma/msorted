class Savings {
  final int id;
  String savingTitle;
  String targetAmount;
  DateTime targetDate;
  String targetAchived;
  String monthlyContri;
  bool isCompleted;
  DateTime dueDate;
  DateTime createdAt;

  Savings({
    required this.id,
    required this.savingTitle,
    required this.targetAmount,
    required this.targetDate,
    required this.monthlyContri,
    required this.targetAchived,
    required this.isCompleted,
    required this.dueDate,
    required this.createdAt,
  });

  factory Savings.fromJson(Map<String, dynamic> json) {
    return Savings(
      id: json['id'] as int,
      savingTitle: json['saving_title'] as String,
      targetAmount: json['target_amount'] as String,
      targetDate: DateTime.parse(json['target_date'] as String),
      monthlyContri: json['monthly_contri'] as String,
      isCompleted: json['is_completed'] as bool,
      createdAt: DateTime.parse(json['created_at'] as String),
      targetAchived: json['target_achieved'] as String,
      dueDate: DateTime.parse(json['due_date'] as String),
    );
  }
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'saving_title': savingTitle,
      'target_amount': targetAmount,
      'target_date': targetDate.toIso8601String(),
      'monthly_contri': monthlyContri,
      'is_completed': isCompleted,
      'created_at': createdAt.toIso8601String(),
    };
  }
}
