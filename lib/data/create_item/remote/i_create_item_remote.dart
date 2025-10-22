import '../../../model/item.dart';

abstract class ICreateItemRemote {
  Future<bool> createItem(Item item);
}
