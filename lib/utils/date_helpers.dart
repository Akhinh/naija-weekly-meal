import '../data/food_pool.dart';

/// The Sunday that starts the week containing [n].
DateTime sundayOf(DateTime n) => DateTime(n.year, n.month, n.day - (n.weekday % 7));

/// [start] plus [days] calendar days (safe across daylight-saving changes).
DateTime addDays(DateTime start, int days) => DateTime(start.year, start.month, start.day + days);

String shortDate(DateTime d) => '${d.day} ${monthNames[d.month - 1]}';
