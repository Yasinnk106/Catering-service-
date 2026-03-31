// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:caterflow_app/app/caterflow_app.dart';

void main() {
  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  testWidgets('renders sign in page before entering the app', (
    WidgetTester tester,
  ) async {
    await _pumpAppAtSize(tester, const Size(393, 852));

    expect(find.byType(TextFormField), findsNWidgets(2));
    expect(find.widgetWithText(FilledButton, 'Sign in'), findsOneWidget);
  });

  testWidgets('sign in opens the catering experience', (
    WidgetTester tester,
  ) async {
    await _pumpAppAtSize(tester, const Size(393, 852));
    await _signIn(tester);

    expect(
      find.text(
        'Events designed around food, service, and the booking experience.',
      ),
      findsOneWidget,
    );
  });

  testWidgets('home event section renders without overflow on compact width', (
    WidgetTester tester,
  ) async {
    await _pumpAppAtSize(tester, const Size(320, 690));
    await _signIn(tester);

    await tester.scrollUntilVisible(
      find.text('Event categories'),
      300,
      scrollable: find.byType(Scrollable).first,
    );
    await _settleUi(tester);

    expect(find.text('Event categories'), findsOneWidget);
    expect(find.text('Wedding'), findsOneWidget);
  });

  testWidgets('opens menu tab without overflow on compact width', (
    WidgetTester tester,
  ) async {
    await _pumpAppAtSize(tester, const Size(320, 690));
    await _signIn(tester);

    await tester.tap(find.text('Menu'));
    await _settleUi(tester);

    expect(find.text('Menu'), findsWidgets);
    expect(find.text('Menu filters'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Rose Pistachio Kulfi Bar'),
      450,
      scrollable: find.byType(Scrollable).first,
    );
    await _settleUi(tester);

    expect(find.text('Rose Pistachio Kulfi Bar'), findsOneWidget);
  });

  testWidgets('chef picks adds curated dishes to the menu', (
    WidgetTester tester,
  ) async {
    await _pumpAppAtSize(tester, const Size(393, 852));
    await _signIn(tester);

    await tester.tap(find.text('Menu'));
    await _settleUi(tester);

    expect(find.text('2 dishes selected'), findsOneWidget);

    await tester.tap(find.widgetWithText(OutlinedButton, 'Chef picks'));
    await _settleUi(tester);

    expect(find.text('5 dishes selected'), findsOneWidget);
    expect(find.textContaining('Chef picks added:'), findsOneWidget);
  });

  testWidgets('booking flow advances through all steps without overflow', (
    WidgetTester tester,
  ) async {
    await _pumpAppAtSize(tester, const Size(320, 690));
    await _signIn(tester);

    await tester.tap(find.text('Booking'));
    await _settleUi(tester);

    expect(find.text('Booking'), findsWidgets);
    expect(find.text('Event details'), findsWidgets);

    await tester.tap(find.widgetWithText(FilledButton, 'Choose menu'));
    await _settleUi(tester);
    expect(find.text('Choose the menu'), findsOneWidget);

    await tester.tap(find.widgetWithText(FilledButton, 'Select services'));
    await _settleUi(tester);
    expect(find.text('Select services'), findsOneWidget);

    await tester.tap(find.widgetWithText(FilledButton, 'Review checkout'));
    await _settleUi(tester);
    expect(find.text('Checkout'), findsOneWidget);
  });

  testWidgets('opens profile tab from navbar without overflow', (
    WidgetTester tester,
  ) async {
    await _pumpAppAtSize(tester, const Size(320, 690));
    await _signIn(tester);

    await tester.tap(find.text('Profile'));
    await _settleUi(tester);

    expect(find.text('Profile'), findsWidgets);

    await tester.scrollUntilVisible(
      find.text('Current planning'),
      300,
      scrollable: find.byType(Scrollable).first,
    );
    await _settleUi(tester);

    expect(find.text('Current planning'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Saved preferences'),
      220,
      scrollable: find.byType(Scrollable).first,
    );
    await _settleUi(tester);

    expect(find.text('Saved preferences'), findsOneWidget);
  });

  testWidgets('profile section exposes log out and returns to sign in', (
    WidgetTester tester,
  ) async {
    await _pumpAppAtSize(tester, const Size(320, 690));
    await _signIn(tester);

    await tester.tap(find.text('Profile'));
    await _settleUi(tester);

    await tester.scrollUntilVisible(
      find.text('Log out'),
      300,
      scrollable: find.byType(Scrollable).first,
    );
    await _settleUi(tester);

    await tester.tap(find.text('Log out'));
    await _settleUi(tester);

    expect(find.widgetWithText(FilledButton, 'Sign in'), findsOneWidget);
    expect(find.text('Welcome back'), findsOneWidget);
  });
}

Future<void> _signIn(WidgetTester tester) async {
  await tester.enterText(
    find.byType(TextFormField).at(0),
    'host@caterflow.com',
  );
  await tester.enterText(find.byType(TextFormField).at(1), 'CaterFlow2026');
  await tester.ensureVisible(find.widgetWithText(FilledButton, 'Sign in'));
  await _settleUi(tester);
  await tester.tap(find.widgetWithText(FilledButton, 'Sign in'));
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 800));
  await _settleUi(tester);
}

Future<void> _pumpAppAtSize(WidgetTester tester, Size size) async {
  tester.view.devicePixelRatio = 1;
  tester.view.physicalSize = size;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);

  await tester.pumpWidget(const CaterflowApp());
  await _settleUi(tester);
}

Future<void> _settleUi(WidgetTester tester) async {
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 300));
  expect(tester.takeException(), isNull);
}
