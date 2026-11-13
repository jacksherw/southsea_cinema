import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:southsea_cinema/main.dart';
import 'package:southsea_cinema/repositories/basket_repository.dart';
import 'package:southsea_cinema/views/basket_view.dart';
import 'package:southsea_cinema/views/movie_listing.dart';

void main() {
  setUp(() {
    rootBundle.clear();
    BasketRepository.instance.clear();
  });

  testWidgets(
    'Add tickets for a film loaded from JSON, remove one, then check out',
    (WidgetTester tester) async {
      await tester.pumpWidget(const SouthseaCinemaApp());
      await tester.pumpAndSettle();

      // Open the first film (loaded from assets/data/movies.json).
      await tester.tap(find.text('BOOK NOW').first);
      await tester.pumpAndSettle();
      expect(find.byType(MovieListing), findsOneWidget);
      expect(find.text('The Truman Show'), findsOneWidget);

      // Add tickets twice so the basket has two lines.
      await tester.ensureVisible(find.text('Add to order'));
      await tester.tap(find.text('Add to order'));
      await tester.pump();
      await tester.tap(find.text('Add to order'));
      await tester.pump();
      expect(BasketRepository.instance.getItems().length, 2);

      // Go back and open the basket from the drawer.
      await tester.pageBack();
      await tester.pumpAndSettle();
      await tester.tap(find.byIcon(Icons.menu));
      await tester.pumpAndSettle();
      await tester.tap(find.text('My Basket'));
      await tester.pumpAndSettle();

      expect(find.byType(BasketView), findsOneWidget);
      expect(find.text('1 x The Truman Show'), findsNWidgets(2));
      expect(find.text('£15.00'), findsOneWidget);

      // Remove one line.
      await tester.tap(find.byIcon(Icons.delete_outline).first);
      await tester.pump();
      expect(find.text('1 x The Truman Show'), findsOneWidget);
      expect(find.text('£7.50'), findsNWidgets(2));

      // Temporary checkout clears the in-memory basket.
      await tester.tap(find.text('Checkout'));
      await tester.pump();
      expect(find.text('Your basket is empty'), findsOneWidget);
      expect(find.text('Thanks, your order has been placed'), findsOneWidget);
      expect(BasketRepository.instance.getItems(), isEmpty);
    },
  );
}