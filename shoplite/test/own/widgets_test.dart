// Лаб 7 · Өөрийн тест — виджет.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shoplite/models/product.dart';
import 'package:shoplite/providers/cart_provider.dart';
import 'package:shoplite/screens/cart_screen.dart';
import 'package:shoplite/widgets/error_view.dart';
import 'package:shoplite/widgets/product_card.dart';

Widget _wrap(Widget child) => MaterialApp(home: Scaffold(body: child));

void main() {
  testWidgets('ProductCard: хөнгөлөлтийн шошго ба хуучин үнэ харагдана', (
    tester,
  ) async {
    const p = Product(
      id: 1,
      title: 'Гутал',
      price: 60,
      discountPercentage: 10,
      stock: 3,
    );

    await tester.pumpWidget(
      _wrap(
        const SizedBox(width: 200, height: 300, child: ProductCard(product: p)),
      ),
    );

    expect(find.text('-10%'), findsOneWidget);
    expect(find.text(r'$54.00'), findsOneWidget); // хөнгөлөлттэй
    expect(find.text(r'$60.00'), findsOneWidget); // зураастай хуучин үнэ
    expect(find.text('Дууссан'), findsNothing);
  });

  testWidgets('ProductCard: нөөц 0 бол "Дууссан", хөнгөлөлтгүй бол шошгогүй', (
    tester,
  ) async {
    const p = Product(id: 2, title: 'Цүнх', price: 30, stock: 0);

    await tester.pumpWidget(
      _wrap(
        const SizedBox(width: 200, height: 300, child: ProductCard(product: p)),
      ),
    );

    expect(find.text('Дууссан'), findsOneWidget);
    expect(find.textContaining('%'), findsNothing);
  });

  testWidgets('ErrorView: "Дахин оролдох" дарахад onRetry дуудагдана', (
    tester,
  ) async {
    var retries = 0;

    await tester.pumpWidget(
      _wrap(ErrorView(message: 'Сүлжээ алга', onRetry: () => retries++)),
    );
    await tester.tap(find.text('Дахин оролдох'));

    expect(find.text('Сүлжээ алга'), findsOneWidget);
    expect(retries, 1);
  });

  testWidgets('CartScreen: хоосон сагсанд хоосон төлөв, хоослох товчгүй', (
    tester,
  ) async {
    await tester.pumpWidget(
      ChangeNotifierProvider(
        create: (_) => CartProvider(),
        child: const MaterialApp(home: CartScreen()),
      ),
    );

    expect(find.text('Сагс хоосон байна'), findsOneWidget);
    expect(find.byTooltip('Сагс хоослох'), findsNothing);
  });
}
