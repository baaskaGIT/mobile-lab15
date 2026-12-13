// Лаб 7 · Өөрийн тест — модель (unit).
// Product.fromJson, Cart, Order-ийн тооцоог сүлжээгүйгээр шалгана.

import 'package:flutter_test/flutter_test.dart';
import 'package:shoplite/models/cart.dart';
import 'package:shoplite/models/order.dart';
import 'package:shoplite/models/product.dart';

void main() {
  group('Product', () {
    test('fromJson: дутуу талбарт анхдагч утга, int үнийг double болгоно', () {
      final p = Product.fromJson({'id': 7, 'title': 'Phone', 'price': 25});

      expect(p.price, 25.0);
      expect(p.stock, 0);
      expect(p.inStock, isFalse);
      expect(p.category, '');
      expect(p.thumbnail, '');
    });

    test('discountedPrice: 2 оронтой бутархай хүртэл тоймлоно', () {
      const p = Product(
        id: 1,
        title: 'A',
        price: 19.99,
        discountPercentage: 12.5,
      );

      // 19.99 × 0.875 = 17.49125 → 17.49
      expect(p.discountedPrice, 17.49);
    });
  });

  group('Cart', () {
    test('нөөцөөс хэтэрвэл OutOfStockException, сагс өөрчлөгдөхгүй', () {
      final cart = Cart();
      const p = Product(id: 1, title: 'A', price: 10, stock: 2);
      cart.add(p, quantity: 2);

      expect(() => cart.add(p), throwsA(isA<OutOfStockException>()));
      expect(cart.totalQuantity, 2);
      expect(cart.totalPrice, 20.0);
    });
  });

  group('Order', () {
    test('fromCart: хөнгөлөлттэй үнэ × тоо + хүргэлтийн төлбөр = total', () {
      const a = Product(
        id: 1,
        title: 'A',
        price: 100,
        discountPercentage: 10,
        stock: 5,
      );
      const b = Product(id: 2, title: 'B', price: 20, stock: 5);

      final order = Order.fromCart(
        const [CartItem(a, 2), CartItem(b, 1)],
        customerName: '  Бат  ',
        phone: '99112233',
        address: 'Улаанбаатар, СБД, 1-р хороо',
        delivery: DeliveryMethod.express,
        now: DateTime(2026, 12, 13),
      );

      expect(order.itemsTotal, 200.0); // 90 × 2 + 20
      expect(order.total, 215.0); // + шуурхай хүргэлт 15
      expect(order.itemCount, 3);
      expect(order.customerName, 'Бат'); // trim хийгдсэн
    });
  });
}
