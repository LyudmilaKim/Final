import 'package:flutter_test/flutter_test.dart';
import 'package:final_project/core/deep_link_parser.dart';
import 'package:final_project/core/formatters.dart';
import 'package:final_project/models/cart_item.dart';
import 'package:final_project/models/dessert.dart';

void main() {
  group('Dessert.fromJson', () {
    test('integer price from the server becomes double (no crash)', () {
      final dessert = Dessert.fromJson({
        'id': 1,
        'name': 'Carrot Cake',
        'category': 'Cakes',
        'price': 3490,
        'rating': 5,
        'weight': 850,
        'description': 'Test',
        'image': '',
      });
      expect(dessert.price, 3490.0);
      expect(dessert.price, isA<double>());
      expect(dessert.rating, 5.0);
    });

    test('missing optional fields get safe defaults', () {
      final dessert = Dessert.fromJson({'id': 2, 'price': 990.5});
      expect(dessert.name, 'Unknown dessert');
      expect(dessert.rating, 0.0);
      expect(dessert.imageUrl, '');
    });

    test('toJson -> fromJson gives an equal object (Equatable)', () {
      const original = Dessert(
        id: 3,
        name: 'Eton Mess',
        category: 'Puddings',
        price: 1690,
        rating: 4.4,
        weight: 300,
        description: 'Meringue',
        imageUrl: '',
      );
      expect(Dessert.fromJson(original.toJson()), original);
    });
  });

  test('CartItem.total = price * quantity', () {
    final item = CartItem(
      dessert: Dessert.fromJson({'id': 1, 'price': 1000}),
      quantity: 3,
    );
    expect(item.total, 3000.0);
  });

  test('formatPrice adds spaces and the tenge sign', () {
    expect(formatPrice(690), '690 ₸');
    expect(formatPrice(12490), '12 490 ₸');
    expect(formatPrice(1234567), '1 234 567 ₸');
  });

  group('DeepLinkParser', () {
    test('parses narxoz://store/product/5', () {
      expect(DeepLinkParser.productId(Uri.parse('narxoz://store/product/5')), 5);
    });
    test('rejects foreign links', () {
      expect(DeepLinkParser.productId(Uri.parse('https://google.com')), isNull);
      expect(DeepLinkParser.productId(Uri.parse('narxoz://store/product/abc')), isNull);
    });
  });
}