import 'dart:ui' show PointerDeviceKind;

import 'package:flutter/gestures.dart' show PointerScrollEvent;
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:grab/app/grab_app.dart';

void main() {
  testWidgets('Home bars slide out on scroll down and return on scroll up', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(320, 640));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await tester.pumpWidget(const GrabApp());

    expect(find.byType(AppBar), findsOneWidget);
    expect(find.text('Search places'), findsOneWidget);
    expect(find.text('Food'), findsOneWidget);
    expect(find.text('Airport ride'), findsOneWidget);
    expect(find.text('Request Now'), findsOneWidget);
    expect(find.byType(NavigationBar), findsOneWidget);

    final header = find.byType(AppBar);
    final navigation = find.byType(NavigationBar);
    final cart = find.byTooltip('Cart');
    final headerTop = tester.getTopLeft(header).dy;
    final navigationTop = tester.getTopLeft(navigation).dy;
    final cartTop = tester.getTopLeft(cart).dy;

    await tester.drag(find.byType(ListView), const Offset(0, -420));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
    expect(tester.getTopLeft(header).dy, lessThan(headerTop));
    expect(tester.getTopLeft(navigation).dy, greaterThan(navigationTop));
    await tester.pumpAndSettle();

    expect(find.text('Pandan coconut cooler').hitTestable(), findsOneWidget);
    expect(tester.getBottomLeft(header).dy, lessThanOrEqualTo(0));
    expect(tester.getTopLeft(navigation).dy, greaterThanOrEqualTo(640));
    expect(navigation.hitTestable(), findsNothing);
    expect(tester.getTopLeft(cart).dy, greaterThan(cartTop));
    expect(cart.hitTestable(), findsOneWidget);

    await tester.drag(find.byType(ListView), const Offset(0, 85));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
    expect(tester.getTopLeft(navigation).dy, lessThan(640));
    await tester.pumpAndSettle();

    expect(tester.getTopLeft(header).dy, closeTo(headerTop, 1));
    expect(tester.getTopLeft(navigation).dy, closeTo(navigationTop, 1));
    expect(tester.getTopLeft(cart).dy, closeTo(cartTop, 1));
    expect(navigation.hitTestable(), findsOneWidget);
  });

  testWidgets(
    'Desktop preview uses the real header layout and supports dragging services',
    (tester) async {
      await tester.binding.setSurfaceSize(const Size(320, 640));
      addTearDown(() => tester.binding.setSurfaceSize(null));
      await tester.pumpWidget(const GrabApp());

      expect(find.text('9:41'), findsNothing);
      expect(find.byIcon(Icons.battery_full), findsNothing);
      final scanner = tester.getCenter(
        find.byIcon(Icons.qr_code_scanner_rounded),
      );
      final search = tester.getCenter(find.byIcon(Icons.search_rounded));
      final profile = tester.getCenter(
        find.byIcon(Icons.person_outline_rounded),
      );
      expect(scanner.dx, lessThan(search.dx));
      expect(search.dx, lessThan(profile.dx));
      expect(scanner.dy, closeTo(search.dy, 1));
      expect(search.dy, closeTo(profile.dy, 1));

      final food = tester.getCenter(find.text('Food'));
      final tukTuk = tester.getCenter(find.text('Tuk-tuk'));
      expect(food.dx, closeTo(tukTuk.dx, 1));
      expect(food.dy, lessThan(tukTuk.dy));
      expect(find.text('More').hitTestable(), findsNothing);
      final indicator = find.bySemanticsLabel('Services scroll position');
      expect(tester.getSize(indicator).width, 26);
      expect(tester.getSemantics(indicator).value, '1 of 2');

      await tester.drag(
        find.byType(GridView),
        const Offset(-250, 0),
        kind: PointerDeviceKind.mouse,
      );
      await tester.pumpAndSettle();
      expect(find.text('More').hitTestable(), findsOneWidget);
      expect(tester.getSemantics(indicator).value, '2 of 2');
      expect(find.byType(AppBar).hitTestable(), findsOneWidget);
      expect(find.byType(NavigationBar).hitTestable(), findsOneWidget);

      await tester.sendEventToBinding(
        const PointerScrollEvent(
          position: Offset(150, 300),
          scrollDelta: Offset(0, 90),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.byType(AppBar).hitTestable(), findsNothing);
      expect(find.byType(NavigationBar).hitTestable(), findsNothing);

      await tester.sendEventToBinding(
        const PointerScrollEvent(
          position: Offset(150, 300),
          scrollDelta: Offset(0, -40),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.byType(AppBar).hitTestable(), findsOneWidget);
      expect(find.byType(NavigationBar).hitTestable(), findsOneWidget);
    },
    variant: const TargetPlatformVariant({TargetPlatform.windows}),
  );

  testWidgets(
    'Request cards slide with the arrow or a drag, and the cart opens above navigation',
    (tester) async {
      await tester.binding.setSurfaceSize(const Size(320, 640));
      addTearDown(() => tester.binding.setSurfaceSize(null));
      await tester.pumpWidget(const GrabApp());

      final carousel = find.byType(PageView);
      final firstRequest = find.text('Take the scenic route along the river');
      final secondRequest = find.text('Reserve a ride for your next flight');
      expect(firstRequest.hitTestable(), findsOneWidget);
      expect(find.text('Request Now').hitTestable(), findsOneWidget);
      expect(find.text('Order Now').hitTestable(), findsNothing);

      await tester.tap(find.byTooltip('Next offer').hitTestable());
      await tester.pumpAndSettle();
      expect(secondRequest.hitTestable(), findsOneWidget);
      expect(find.text('Order Now').hitTestable(), findsOneWidget);
      expect(find.text('Request Now').hitTestable(), findsNothing);
      expect(
        find.descendant(of: carousel, matching: find.byType(RawScrollbar)),
        findsNothing,
      );

      await tester.drag(
        carousel,
        const Offset(230, 0),
        kind: PointerDeviceKind.mouse,
      );
      await tester.pumpAndSettle();
      expect(firstRequest.hitTestable(), findsOneWidget);

      final cart = find.byTooltip('Cart');
      expect(tester.getCenter(cart).dx, greaterThan(160));
      expect(
        tester.getRect(cart).bottom,
        lessThanOrEqualTo(tester.getTopLeft(find.byType(NavigationBar)).dy),
      );

      await tester.tap(cart);
      await tester.pumpAndSettle();
      expect(find.text('Your cart is empty.'), findsOneWidget);
      expect(tester.getSize(find.text('Your cart')).width, greaterThan(250));
    },
    variant: const TargetPlatformVariant({TargetPlatform.windows}),
  );
}
