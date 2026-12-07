import 'week.dart';

class SavedPlan {
  final String name;
  final DateTime savedAt;
  final Week week;
  SavedPlan(this.name, this.savedAt, this.week);

  Map<String, dynamic> toJson() => {'name': name, 'at': savedAt.toIso8601String(), 'week': weekToJson(week)};

  factory SavedPlan.fromJson(Map j) =>
      SavedPlan(j['name'] as String, DateTime.parse(j['at'] as String), weekFromJson(j['week'] as List));
}
