// Лаборатори 6 — Даалгавар C1–C4. Cloud Firestore захиалга.

// cloud_firestore-д ч `Order` (индексийн эрэмбэ) гэсэн класс бий → hide.
import 'package:cloud_firestore/cloud_firestore.dart' hide Order;

import '../../models/order.dart';
import '../../models/order_status.dart';

/// Захиалгыг Cloud Firestore-д хадгална.
///
///   users/{uid}/orders/{cloudKey}
///
/// Хэрэглэгч бүрийн өгөгдөл өөрийн `users/{uid}` дор байдаг тул
/// Security Rules-ээр «зөвхөн өөрийнхөө өгөгдлийг» гэж хязгаарлахад хялбар.
class OrderCloudRepository {
  OrderCloudRepository(this._db);

  final FirebaseFirestore _db;

  CollectionReference<Map<String, dynamic>> _orders(String uid) =>
      _db.collection('users').doc(uid).collection('orders');

  /// Захиалгыг upload хийж баримтын id-г буцаана. `set` + тогтмол id тул
  /// дахин дуудахад давхардахгүй, зөвхөн дарж бичнэ.
  Future<String> upload(String uid, Order order) async {
    // add() биш set() + тогтмол id → дахин дуудахад давхардахгүй (idempotent).
    final doc = _orders(uid).doc(order.cloudKey);
    await doc.set(_data(order));
    return doc.id;
  }

  /// Олон захиалгыг нэг batch-аар (атомар) upload хийнэ.
  Future<int> uploadAll(String uid, List<Order> orders) async {
    if (orders.isEmpty) return 0;
    final batch = _db.batch();
    for (final order in orders) {
      batch.set(_orders(uid).doc(order.cloudKey), _data(order));
    }
    await batch.commit();
    return orders.length;
  }

  Map<String, Object?> _data(Order order) => {
    ...order.toFirestore(),
    'updatedAt': FieldValue.serverTimestamp(),
  };

  /// Бодит цагийн жагсаалт — шинэ нь эхэндээ. Өөр төхөөрөмжөөс нэмсэн
  /// захиалга ч автоматаар орж ирнэ (snapshots()).
  ///
  ///
  /// Бонус B3: includeMetadataChanges: true — бичилт серверт очих үед ч шинэ
  /// утга цацна; doc.metadata.hasPendingWrites-ээр «илгээгдээгүй» тэмдэг.
  Stream<List<Order>> watch(String uid) =>
      _orders(uid)
          .orderBy('createdAt', descending: true)
          .snapshots(includeMetadataChanges: true)
          .map(
            (snap) => [
              for (final d in snap.docs)
                Order.fromFirestore(
                  d.id,
                  d.data(),
                ).copyWith(hasPendingWrites: d.metadata.hasPendingWrites),
            ],
          );

  Future<void> updateStatus(String uid, String remoteId, OrderStatus status) =>
      _orders(uid).doc(remoteId).update({
        'status': status.name,
        'updatedAt': FieldValue.serverTimestamp(),
      });
}
