import 'package:finanzas_personales/data/create_item/remote/i_create_item_remote.dart';
import 'package:finanzas_personales/data/create_item/repository/i_create_item_repository.dart';
import 'package:finanzas_personales/model/item.dart';

class CreateItemRepository implements ICreateItemRepository {
  CreateItemRepository(this.remote);

  final ICreateItemRemote remote;

  @override
  Future<bool> createItem(Item item) {
    return remote.createItem(item);
  }
}
