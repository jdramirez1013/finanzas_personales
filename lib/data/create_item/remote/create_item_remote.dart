import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:finanzas_personales/data/create_item/remote/i_create_item_remote.dart';
import 'package:finanzas_personales/model/item.dart';

class CreateItemRemote implements ICreateItemRemote {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  @override
  Future<bool> createItem(Item item) async {
    Timestamp timestamp = Timestamp.now();

    if (item.typeItem == TypeItem.INGRESO) {
      var result = await _firestore
          .collection('ingresos')
          .add(item.toMap()..['date'] = timestamp);
      return result != null;
    } else {
      var result = await _firestore
          .collection('gastos')
          .add(item.toMap()..['date'] = timestamp);
      return result != null;
    }
  }
}
