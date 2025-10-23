import 'package:bloc/bloc.dart';
import 'package:collection/collection.dart';
import 'package:finanzas_personales/model/item.dart';
import 'package:finanzas_personales/screens/graphics/data_graphic.dart';

import '../../../data/home/repository/i_home_repository.dart';

part 'graphics_state.dart';

class GraphicsCubit extends Cubit<GraphicsState> {
  GraphicsCubit(this.repository) : super(GraphicsState());

  IHomeRepository repository;
  List<Item> gastos = [];
  List<Item> ingresos = [];
  List<DataGraphic> dataIngresos = [];
  List<DataGraphic> dataGastos = [];

  void getData() {
    repository.getGastos().listen((data) {
      gastos = data;
      var list = groupBy(gastos, (Item item) => item.category);

      var kys = list.keys.toList();

      dataGastos = [];
      for (var i = 0; i < kys.length; i++) {
        var data = DataGraphic(
          kys[i]!,
          list[kys[i]]!.fold<double>(0, (prev, curr) => prev + curr.amount!),
        );
        dataGastos.add(data);
      }
      emit(GraphicsLoadData(dataGastos, dataIngresos));
    });

    repository.getIngresos().listen((data) {
      ingresos = data;

      var list = groupBy(ingresos, (Item item) => item.category);

      var kys = list.keys.toList();

      dataIngresos = [];
      for (var i = 0; i < kys.length; i++) {
        var data = DataGraphic(
          kys[i]!,
          list[kys[i]]!.fold<double>(0, (prev, curr) => prev + curr.amount!),
        );
        dataIngresos.add(data);
      }

      emit(GraphicsLoadData(dataGastos, dataIngresos));
    });
  }
}
