import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:southsea_cinema/models/basket_item.dart';
import 'package:southsea_cinema/models/movie.dart';
import 'package:southsea_cinema/repositories/basket_repository.dart';
import 'package:southsea_cinema/views/basket_view.dart';

const Movie testMovie = Movie(
  id: 'test',
  title: 'Test Film',
  synopsis: 'A test synopsis.',
  ageRating: 'PG',
  runtime: '100 mins',
  screeningTime: '19:00',
  ticketPrice: 10.0,
  imagePath: 'assets/images/test.jpeg',
);

void main() {
  setUp(() {
    BasketRepository.instance.clear();
  });

  group('BasketView', () {
    testWidgets('shows the empty message when the basket has no tickets', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(const MaterialApp(home: BasketView()));

      expect(find.text('Your basket is empty'), findsOneWidget);
      expect(find.text('Checkout'), findsNothing);
    });

    testWidgets('shows ticket lines, the total and a checkout button', (
      WidgetTester tester,
    ) async {
      BasketRepository.instance.addItem(
        const BasketItem(movie: testMovie, quantity: 2),
      );

      await tester.pumpWidget(const MaterialApp(home: BasketView()));

      expect(find.text('Your basket'), findsOneWidget);
      expect(find.text('2 x Test Film'), findsOneWidget);
      expect(find.text('Total to pay'), findsOneWidget);
      expect(find.text('£20.00'), findsNWidgets(2));
      expect(find.text('Checkout'), findsOneWidget);
    });

    testWidgets('removes a line and updates the total', (
      WidgetTester tester,
    ) async {
      BasketRepository.instance.addItem(
        const BasketItem(movie: testMovie, quantity: 2),
      );
      BasketRepository.instance.addItem(
        const BasketItem(movie: testMovie, quantity: 1),
      );

      await tester.pumpWidget(const MaterialApp(home: BasketView()));
      expect(find.text('£30.00'), findsOneWidget);

      await tester.tap(find.byIcon(Icons.delete_outline).first);
      await tester.pump();

      expect(find.text('2 x Test Film'), findsNothing);
      expect(find.text('1 x Test Film'), findsOneWidget);
      expect(find.text('£10.00'), findsNWidgets(2));
      expect(BasketRepository.instance.getItems().length, 1);
    });

    testWidgets('checkout clears the basket and shows a confirmation', (
      WidgetTester tester,
    ) async {
      BasketRepository.instance.addItem(
        const BasketItem(movie: testMovie, quantity: 2),
      );

      await tester.pumpWidget(const MaterialApp(home: BasketView()));
      await tester.tap(find.text('Checkout'));
      await tester.pump();

      expect(find.text('Your basket is empty'), findsOneWidget);
      expect(find.text('Thanks, your order has been placed'), findsOneWidget);
      expect(BasketRepository.instance.getItems(), isEmpty);
    });
  });
}