import 'package:devflow1/main.dart';
import 'package:devflow1/screens/home_screen.dart';
import 'package:devflow1/screens/splash_screen.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets('shows the splash screen, then the built-in cards', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({});

    await tester.pumpWidget(const DevFlowApp());
    expect(find.byType(SplashScreen), findsOneWidget);

    // The splash screen stays for two seconds before opening the home screen.
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();

    expect(find.byType(HomeScreen), findsOneWidget);
    // HTTP requests fail in widget tests, so the 16 built-in cards are used.
    expect(find.text('1 / 16 cartes'), findsOneWidget);
  });
}
