import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:islami_app_sat_c21/main.dart';
import 'package:islami_app_sat_c21/ui/screens/hadeth_details/hadeth_details_screen.dart';
import 'package:islami_app_sat_c21/ui/screens/home/tabs/hadeth/widget/hadeth_card.dart';
import 'package:islami_app_sat_c21/ui/screens/home/tabs/quran/widget/sura_item.dart';

Future<void> openHome(WidgetTester tester) async {
  // big surface: the test font (Ahem) draws every letter as a wide square
  tester.view.physicalSize = const Size(2400, 4000);
  tester.view.devicePixelRatio = 2;
  addTearDown(tester.view.reset);

  await tester.pumpWidget(const MyApp());
  await tester.pump(const Duration(seconds: 2));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('Hadeth card opens hadeth details', (tester) async {
    await openHome(tester);

    await tester.tap(find.text('Hadeth'));
    await tester.pumpAndSettle();
    expect(find.byType(HadethCard), findsWidgets);

    // the carousel is infinite, so tap the card in the middle of it
    await tester.tapAt(tester.getCenter(find.byType(CarouselSlider)));
    await tester.pumpAndSettle();

    expect(find.byType(HadethDetailsScreen), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Sura item opens sura details with static verses', (
    tester,
  ) async {
    await openHome(tester);

    // tap a text inside the first item (the middle of the row is empty space)
    await tester.tap(
      find
          .descendant(
            of: find.byType(SuraItem).first,
            matching: find.byType(Text),
          )
          .first,
    );
    await tester.pumpAndSettle();

    expect(find.textContaining('نص الآية يظهر هنا'), findsWidgets);
    expect(tester.takeException(), isNull);
  });
}
