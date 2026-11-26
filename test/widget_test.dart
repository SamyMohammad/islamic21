import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:islami_app_sat_c21/main.dart';
import 'package:islami_app_sat_c21/ui/screens/home/home_screen.dart';
import 'package:islami_app_sat_c21/ui/screens/splash/splash_screen.dart';

void main() {
  testWidgets('Splash shows logo then opens home screen', (tester) async {
    // big surface: the test font (Ahem) draws every letter as a wide square
    tester.view.physicalSize = const Size(2400, 4000);
    tester.view.devicePixelRatio = 2;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const MyApp());
    expect(find.byType(SplashScreen), findsOneWidget);

    // wait for the 2 seconds delay and the route animation
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();

    expect(find.byType(HomeScreen), findsOneWidget);
  });
}
