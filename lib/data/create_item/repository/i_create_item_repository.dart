import '../../../model/item.dart';

abstract class ICreateItemRepository {
  Future<bool> createItem(Item item);
}
