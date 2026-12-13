// Лаб 7 · Өөрийн тест — mocktail.
// ProductRepository-г mock-оор сольж CatalogProvider-ийн логикийг сүлжээгүй шалгана
// (dependency injection: provider нь repository-г constructor-оор авдаг).

import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:shoplite/data/api_client.dart';
import 'package:shoplite/data/product_repository.dart';
import 'package:shoplite/models/product.dart';
import 'package:shoplite/models/product_page.dart';
import 'package:shoplite/providers/catalog_provider.dart';
import 'package:shoplite/providers/catalog_state.dart';

class MockProductRepository extends Mock implements ProductRepository {}

List<Product> _items(int from, int count) => [
  for (var i = from; i < from + count; i++)
    Product(id: i, title: 'P$i', price: 1),
];

void main() {
  late MockProductRepository repo;

  setUp(() => repo = MockProductRepository());

  test('refresh эхний хуудсыг skip: 0-ээр авна', () async {
    when(() => repo.fetchProducts(limit: 10, skip: 0)).thenAnswer(
      (_) async =>
          const ProductPage(products: [], total: 0, skip: 0, limit: 10),
    );
    final catalog = CatalogProvider(repo, pageSize: 10);

    await catalog.refresh();

    expect(catalog.hasMore, isFalse);
    expect(catalog.state, isA<CatalogEmpty>());
    verify(() => repo.fetchProducts(limit: 10, skip: 0)).called(1);
  });

  test(
    'loadMore дараагийн хуудсыг skip = ачаалсан тоогоор авч нэмнэ',
    () async {
      when(() => repo.fetchProducts(limit: 2, skip: 0)).thenAnswer(
        (_) async =>
            ProductPage(products: _items(1, 2), total: 3, skip: 0, limit: 2),
      );
      when(() => repo.fetchProducts(limit: 2, skip: 2)).thenAnswer(
        (_) async =>
            ProductPage(products: _items(3, 1), total: 3, skip: 2, limit: 2),
      );
      final catalog = CatalogProvider(repo, pageSize: 2);

      await catalog.refresh();
      await catalog.loadMore();

      expect(catalog.products.map((p) => p.id), [1, 2, 3]);
      expect(catalog.hasMore, isFalse);
      verify(() => repo.fetchProducts(limit: 2, skip: 2)).called(1);
    },
  );

  test('ApiException бол CatalogFailed төлөв, мессеж хадгална', () async {
    when(() => repo.fetchProducts(limit: 20, skip: 0))
        .thenThrow(const ApiException('Сүлжээ алга'));
    final catalog = CatalogProvider(repo);

    await catalog.refresh();

    final state = catalog.state;
    expect(state, isA<CatalogFailed>());
    expect((state as CatalogFailed).message, 'Сүлжээ алга');
  });

  test(
    'хайлт debounce: хурдан бичсэн 3 үсгээс зөвхөн сүүлийнх нь search дуудна',
    () async {
      when(
        () => repo.search(
          any(),
          limit: any(named: 'limit'),
          skip: any(named: 'skip'),
        ),
      ).thenAnswer(
        (_) async =>
            ProductPage(products: _items(1, 1), total: 1, skip: 0, limit: 20),
      );
      final catalog = CatalogProvider(
        repo,
        debounce: const Duration(milliseconds: 50),
      );

      catalog.setQuery('p');
      catalog.setQuery('ph');
      catalog.setQuery('pho ');
      await Future<void>.delayed(const Duration(milliseconds: 100));

      verify(() => repo.search('pho', limit: 20, skip: 0)).called(1);
      verifyNever(
        () => repo.search(
          'p',
          limit: any(named: 'limit'),
          skip: any(named: 'skip'),
        ),
      );
      expect(catalog.products, hasLength(1));
      catalog.dispose();
    },
  );
}
