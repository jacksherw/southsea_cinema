import 'package:flutter_test/flutter_test.dart';
import 'package:southsea_cinema/models/basket_item.dart';
import 'package:southsea_cinema/models/movie.dart';

const Movie testMovie = Movie(
  id: 'test',
  title: 'Test Film',
  synopsis: 'A test synopsis.',
  ageRating: 'PG',
  runtime: '100 mins',
  screeningTime: '19:00',
  ticketPrice: 7.5,
  imagePath: 'assets/images/test.jpeg',
);

void main() {
  group('BasketItem', () {
    test('stores the movie and quantity', () {
      const BasketItem item = BasketItem(movie: testMovie, quantity: 3);

      expect(item.movie.id, 'test');
      expect(item.quantity, 3);
    });

    test('lineTotal multiplies ticket price by quantity', () {
      const BasketItem item = BasketItem(movie: testMovie, quantity: 3);

      expect(item.lineTotal, 22.5);
      expect(item.formattedLineTotal, '£22.50');
    });
  });
}