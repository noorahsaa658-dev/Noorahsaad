import 'package:flutter/material.dart';

import 'package:flutter_test/flutter_test.dart';

import 'package:masar/passengerlist/passengerlist_widget.dart';

import 'package:masar/flutter_flow/flutter_flow_theme.dart';

import 'package:shared_preferences/shared_preferences.dart';

import 'package:google_fonts/google_fonts.dart';

void main() {

  setUp(() async {

    SharedPreferences.setMockInitialValues({});

    await FlutterFlowTheme.initialize();

    GoogleFonts.config.allowRuntimeFetching = false;

  });

  testWidgets('Page loading time', (tester) async {

    await tester.binding.setSurfaceSize(

      const Size(800, 1200),

    );

    final timer = Stopwatch()..start();

    await tester.pumpWidget(

      const MaterialApp(

        home: PassengerlistWidget(),

      ),

    );

    await tester.pumpAndSettle();

    timer.stop();

    print('Loading time: ${timer.elapsedMilliseconds} ms');

    expect(tester.takeException(), isNull);

    expect(timer.elapsedMilliseconds, lessThanOrEqualTo(1000));

    await tester.binding.setSurfaceSize(null);
    });
  testWidgets('Average loading time', (tester) async {

    await tester.binding.setSurfaceSize(const Size(800, 1200));

    int total = 0;

    for (int i = 0; i < 10; i++) {

      await tester.pumpWidget(const SizedBox.shrink());

      final timer = Stopwatch()..start();

      await tester.pumpWidget(

        const MaterialApp(home: PassengerlistWidget()),

      );

      await tester.pumpAndSettle();

      timer.stop();

      total += timer.elapsedMilliseconds;

      expect(tester.takeException(), isNull);

    }

    final average = total / 10;

    print('Average loading time: $average ms');

    expect(average, lessThanOrEqualTo(1000));

    await tester.binding.setSurfaceSize(null);

  });

  testWidgets('Page reliability', (tester) async {

    await tester.binding.setSurfaceSize(const Size(800, 1200));

    for (int i = 0; i < 150; i++) {

      await tester.pumpWidget(const SizedBox.shrink());

      await tester.pumpWidget(

        const MaterialApp(home: PassengerlistWidget()),

      );

      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull);

    }

    print('150 page loading attempts completed without errors');

    await tester.binding.setSurfaceSize(null);
    });
    
}
    
