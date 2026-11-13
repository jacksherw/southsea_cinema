import 'package:flutter_test/flutter_test.dart';
import 'package:southsea_cinema/models/basket_item.dart';
import 'package:southsea_cinema/models/movie.dart';
import 'package:southsea_cinema/repositories/basket_repository.dart';

const Movie testMovie1 = Movie(
  id: 'film-one',
  title: 'Film One',
  synopsis: 'First test film.',
  ageRating: 'U',
  runtime: '90 mins',
  screeningTime: '17:00',
  ticketPrice: 10.0,
  imagePath: 'assets/images/one.jpeg',
);

const Movie testMovie2 = Movie(
  id: 'film-two',
  title: 'Film Two',
  synopsis: 'Second test film.',
  ageRating: 'PG',
  runtime: '100 mins',
  screeningTime: '19:00',
  ticketPrice: 6.0,
  imagePath: 'assets/images/two.jpeg',
);

void main() {
  setUp(() {
    BasketRepository.instance.clear();
  });

  group('BasketRepository', () {
    test('starts empty with a zero total', () {
      final BasketRepository basket = BasketRepository.instance;

      expect(basket.getItems(), isEmpty);
      expect(basket.getTotalTickets(), 0);
      expect(basket.getTotal(), 0.0);
    });

    test('adds items and calculates tickets and total', () {
      final BasketRepository basket = BasketRepository.instance;
      basket.addItem(const BasketItem(movie: testMovie1, quantity: 2));
      basket.addItem(const BasketItem(movie: testMovie2, quantity: 1));

      expect(basket.getItems().length, 2);
      expect(basket.getTotalTickets(), 3);
      expect(basket.getTotal(), 26.0);
    });

    test('ignores items with a quantity below one', () {
      final BasketRepository basket = BasketRepository.instance;
      basket.addItem(const BasketItem(movie: testMovie1, quantity: 0));

      expect(basket.getItems(), isEmpty);
    });

    test('removes an item by index and updates the total', () {
      final BasketRepository basket = BasketRepository.instance;
      basket.addItem(const BasketItem(movie: testMovie1, quantity: 2));
      basket.addItem(const BasketItem(movie: testMovie2, quantity: 1));

      basket.removeItem(0);

      expect(basket.getItems().length, 1);
      expect(basket.getItems().first.movie.id, 'film-two');
      expect(basket.getTotal(), 6.0);
    });

    test('removeItem ignores an invalid index', () {
      final BasketRepository basket = BasketRepository.instance;
      basket.addItem(const BasketItem(movie: testMovie1, quantity: 1));

      basket.removeItem(5);
      basket.removeItem(-1);

      expect(basket.getItems().length, 1);
    });

    test('clear empties the basket', () {
      final BasketRepository basket = BasketRepository.instance;
      basket.addItem(const BasketItem(movie: testMovie1, quantity: 2));

      basket.clear();

      expect(basket.getItems(), isEmpty);
      expect(basket.getTotal(), 0.0);
    });

    test('getItems returns an unmodifiable list', () {
      final BasketRepository basket = BasketRepository.instance;
      basket.addItem(const BasketItem(movie: testMovie1, quantity: 1));

      expect(
        () => basket.getItems().add(
              const BasketItem(movie: testMovie2, quantity: 1),
            ),
        throwsUnsupportedError,
      );
    });
  });
}