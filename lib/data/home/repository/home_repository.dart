import 'package:finanzas_personales/data/home/remote/i_home_remote.dart';
import 'package:finanzas_personales/data/home/repository/i_home_repository.dart';
import 'package:finanzas_personales/model/item.dart';

class HomeRepository implements IHomeRepository {
  HomeRepository(this.remote);

  IHomeRemote remote;

  @override
  Stream<List<Item>> getGastos() {
    return remote.getGastos();
  }

  @override
  Stream<List<Item>> getIngresos() {
    return remote.getIngresos();
  }
}
