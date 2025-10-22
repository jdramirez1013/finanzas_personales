import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:finanzas_personales/data/home/remote/i_home_remote.dart';
import 'package:finanzas_personales/model/item.dart';

class HomeRemote implements IHomeRemote {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  @override
  Stream<List<Item>> getGastos() {
    return _firestore
        .collection("gastos")
        .orderBy('date', descending: false)
        .withConverter<Item>(
          fromFirestore:
              (data, opt) =>
                  Item().fromMap(data.data()!, data.id, TypeItem.GASTO),
          toFirestore: (data, opt) => Item().toMap(),
        )
        .snapshots()
        .map((query) => query.docs.map((snapshot) => snapshot.data()).toList());
  }

  @override
  Stream<List<Item>> getIngresos() {
    return _firestore
        .collection("ingresos")
        .orderBy('date', descending: false)
        .withConverter<Item>(
          fromFirestore:
              (data, opt) =>
                  Item().fromMap(data.data()!, data.id, TypeItem.INGRESO),
          toFirestore: (data, opt) => Item().toMap(),
        )
        .snapshots()
        .map((query) => query.docs.map((snapshot) => snapshot.data()).toList());
  }
}
