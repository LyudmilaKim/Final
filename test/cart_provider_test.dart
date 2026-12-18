import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:final_project/models/dessert.dart';
import 'package:final_project/providers/cart_provider.dart';
import 'package:final_project/services/storage_service.dart';
void main() {
  const cake = Dessert(
    id: 1,
    name: 'Chocolate Gateau',
    category: 'Cakes',
    price: 4990,
    rating: 4.9,
    weight: 900,
    description: '',
    imageUrl: '',
  );

  setUp(() => SharedPreferences.setMockInitialValues({}));

  test('add / removeOne update count, total and notify listeners', () async {
    final storage = await StorageService.init();
    final cart = CartProvider(storage);
    var notifications = 0;
    cart.addListener(() => notifications++);

    cart.add(cake);
    cart.add(cake);
    expect(cart.totalCount, 2);
    expect(cart.totalPrice, 9980.0);

    cart.removeOne(cake.id);
    expect(cart.quantityOf(cake.id), 1);
    expect(notifications, 3);
  });

  test('"Kill App & Restart": cart is restored from disk', () async {
    final storage = await StorageService.init();
    CartProvider(storage)
      ..add(cake)
      ..add(cake);
    await Future<void>.delayed(Duration.zero);

    final restarted = CartProvider(
      storage,
      initialItems: (await StorageService.init()).loadCart(),
    );
    expect(restarted.quantityOf(cake.id), 2);
  });

  test('theme flag is persisted', () async {
    final storage = await StorageService.init();
    await storage.saveDarkMode(true);
    expect((await StorageService.init()).loadDarkMode(), isTrue);
  });
}