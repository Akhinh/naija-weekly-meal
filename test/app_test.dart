import 'package:flutter_test/flutter_test.dart';
import 'package:naija_meals/app.dart';
import 'package:naija_meals/state/app_state.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets('shows the week and an empty favourites tab', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final state = AppState();
    await tester.runAsync(() => state.load());

    await tester.pumpWidget(NaijaMealsApp(state: state));
    expect(find.text('This week'), findsOneWidget);
    expect(find.text('MORNING'), findsOneWidget);

    await tester.tap(find.text('Favourites'));
    await tester.pump();
    expect(find.text('No favourites yet'), findsOneWidget);
  });
}