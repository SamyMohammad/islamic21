import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:islami_app_sat_c21/data/quran_repository.dart';
import 'package:islami_app_sat_c21/main.dart';
import 'package:islami_app_sat_c21/model/quran_resources.dart';
import 'package:islami_app_sat_c21/ui/screens/hadeth_details/hadeth_details_screen.dart';
import 'package:islami_app_sat_c21/ui/screens/home/tabs/hadeth/widget/hadeth_card.dart';
import 'package:islami_app_sat_c21/ui/screens/home/tabs/quran/widget/sura_item.dart';

// wait for the assets (real async work) and for the animations
Future<void> settle(WidgetTester tester) async {
  for (int i = 0; i < 10; i++) {
    await tester.runAsync(
      () => Future.delayed(const Duration(milliseconds: 50)),
    );
    await tester.pump(const Duration(milliseconds: 100));
  }
}

Future<void> openHome(WidgetTester tester) async {
  // big surface: the test font (Ahem) draws every letter as a wide square
  tester.view.physicalSize = const Size(2400, 4000);
  tester.view.devicePixelRatio = 2;
  addTearDown(tester.view.reset);

  await tester.pumpWidget(const MyApp());
  await tester.pump(const Duration(seconds: 2));
  // the hadeth tab already loads its files (IndexedStack builds all tabs)
  await settle(tester);
}

// tap a text inside the item (the middle of the row is empty space)
Future<void> tapSura(WidgetTester tester, int index) async {
  await tester.tap(
    find
        .descendant(
          of: find.byType(SuraItem).at(index),
          matching: find.byType(Text),
        )
        .first,
  );
  // the page opens, then the verses load from an asset
  await settle(tester);
}

void main() {
  // no internet in tests: use the default font
  setUpAll(() => GoogleFonts.config.allowRuntimeFetching = false);

  testWidgets('Hadeth card opens hadeth details', (tester) async {
    await openHome(tester);

    await tester.tap(find.text('Hadeth'));
    await settle(tester);
    expect(find.byType(HadethCard), findsWidgets);

    // tap the card in the middle of the carousel
    await tester.tapAt(tester.getCenter(find.byType(CarouselSlider)));
    await settle(tester);

    expect(find.byType(HadethDetailsScreen), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('First sura shows its verses from the file', (tester) async {
    await openHome(tester);
    var verses = (await tester.runAsync(
      () => QuranRepository().loadVerses(QuranResources.suras[0]),
    ))!;

    await tapSura(tester, 0);

    expect(find.textContaining(verses.first), findsWidgets);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Second sura has no file yet and shows a message', (
    tester,
  ) async {
    await openHome(tester);

    await tapSura(tester, 1);

    expect(find.text('This sura is not available yet'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Typing in the search box filters the suras', (tester) async {
    await openHome(tester);

    await tester.enterText(find.byType(TextField), 'يس');
    await settle(tester);
    expect(find.byType(SuraItem), findsOneWidget);

    // the clear button brings the list back
    await tester.tap(find.byIcon(Icons.clear));
    await settle(tester);
    expect(find.byIcon(Icons.clear), findsNothing);
    expect(find.byType(SuraItem).evaluate().length, greaterThan(1));
  });

  testWidgets('Search with no result shows a message', (tester) async {
    await openHome(tester);

    await tester.enterText(find.byType(TextField), 'zzzz');
    await settle(tester);

    expect(find.byType(SuraItem), findsNothing);
    expect(find.text('No sura found'), findsOneWidget);
  });
}
