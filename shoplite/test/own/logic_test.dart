// Лаб 7 · Өөрийн тест — validators, catalog_utils, CartProvider (unit).

import 'package:flutter_test/flutter_test.dart';
import 'package:shoplite/core/catalog_utils.dart';
import 'package:shoplite/core/validators.dart';
import 'package:shoplite/models/cart.dart';
import 'package:shoplite/models/product.dart';
import 'package:shoplite/providers/cart_provider.dart';

void main() {
  test('validatePhone: 8 оронтой, 6–9-өөр эхэлсэн дугаарыг л зөвшөөрнө', () {
    expect(validatePhone('99112233'), isNull);
    expect(validatePhone('9911 2233'), isNull); // зайг хасна
    expect(validatePhone(''), isNotNull);
    expect(validatePhone('1234567'), isNotNull); // 7 оронтой
    expect(validatePhone('51123456'), isNotNull); // 5-аар эхэлсэн
  });

  test('validateAddress: 10-аас богино хаягийг татгалзана', () {
    expect(validateAddress('   '), 'Хаягаа оруулна уу');
    expect(validateAddress('СБД 1'), 'Хаягаа дэлгэрэнгүй бичнэ үү');
    expect(validateAddress('СБД, 1-р хороо, 5-р байр'), isNull);
  });

  test('gridColumnCount: 600 ба 900 хил дээр баганын тоо солигдоно', () {
    expect(gridColumnCount(599), 2);
    expect(gridColumnCount(600), 3);
    expect(gridColumnCount(899), 3);
    expect(gridColumnCount(900), 4);
  });

  test(
    'filterProducts: ангилал ба том/жижиг үсэг ялгахгүй хайлт хамт ажиллана',
    () {
      const products = [
        Product(id: 1, title: 'iPhone 9', price: 1, category: 'smartphones'),
        Product(id: 2, title: 'Phone case', price: 1, category: 'accessories'),
        Product(id: 3, title: 'Laptop', price: 1, category: 'laptops'),
      ];

      final result = filterProducts(
        products,
        category: 'smartphones',
        query: '  PHONE ',
      );

      expect(result.map((p) => p.id), [1]);
    },
  );

  group('CartProvider', () {
    const p = Product(id: 1, title: 'A', price: 10, stock: 1);

    test('add → notifyListeners, quantityOf шинэчлэгдэнэ', () {
      final cart = CartProvider();
      var calls = 0;
      cart.addListener(() => calls++);

      cart.add(p);

      expect(calls, 1);
      expect(cart.quantityOf(1), 1);
    });

    test('нөөц хэтэрвэл listener дуудагдахгүй', () {
      final cart = CartProvider()..add(p);
      var calls = 0;
      cart.addListener(() => calls++);

      expect(() => cart.add(p), throwsA(isA<OutOfStockException>()));
      expect(calls, 0);
    });
  });
}
