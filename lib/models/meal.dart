class Meal {
  String main;
  List<String> alts;
  Meal(this.main, this.alts);

  Map<String, dynamic> toJson() => {'m': main, 'a': alts};
  factory Meal.fromJson(Map j) => Meal(j['m'] as String, List<String>.from(j['a'] as List));
  Meal clone() => Meal(main, [...alts]);
}
