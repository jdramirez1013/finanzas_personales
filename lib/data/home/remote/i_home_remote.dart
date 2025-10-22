import 'package:finanzas_personales/model/item.dart';

abstract class IHomeRemote {
  Stream<List<Item>> getGastos();
  Stream<List<Item>> getIngresos();
}
