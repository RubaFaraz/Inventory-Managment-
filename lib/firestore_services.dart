import 'package:cloud_firestore/cloud_firestore.dart';
import 'item_model.dart';

class FirestoreService {
  final CollectionReference items =
  FirebaseFirestore.instance.collection('Inventory');

  Future<void> addItem(Item item) => items.add(item.toMap());

  Stream<List<Item>> getItems() => items.snapshots().map(
        (snapshot) => snapshot.docs
        .map((doc) =>
        Item.fromMap(doc.data() as Map<String, dynamic>, doc.id))
        .toList(),
  );

  Future<void> updateItem(Item item) =>
      items.doc(item.id).update(item.toMap());

  Future<void> deleteItem(String id) => items.doc(id).delete();
}
