import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:southsea_cinema/models/basket_item.dart';
import 'package:southsea_cinema/models/movie.dart';
import 'package:southsea_cinema/repositories/basket_repository.dart';
import 'package:southsea_cinema/views/movie_listing.dart';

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

  testWidgets('Add to order puts the selected tickets in the basket', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(home: MovieListing(movie: testMovie)),
    );

    expect(find.text('Test Film'), findsOneWidget);
    expect(find.text('Ticket price: £10.00'), findsOneWidget);

    await tester.ensureVisible(find.text('Add to order'));
    await tester.tap(find.text('Add to order'));
    await tester.pump();

    final List<BasketItem> items = BasketRepository.instance.getItems();
    expect(items.length, 1);
    expect(items.first.movie.id, 'test');
    expect(items.first.quantity, 1);
    expect(
      find.text('1 ticket(s) added to order for Test Film'),
      findsOneWidget,
    );
  });
}