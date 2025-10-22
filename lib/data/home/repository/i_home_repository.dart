import '../../../model/item.dart';

abstract class IHomeRepository {
  Stream<List<Item>> getGastos();
  Stream<List<Item>> getIngresos();
}
