import 'package:bloc/bloc.dart';
import 'package:finanzas_personales/data/home/repository/i_home_repository.dart';
import 'package:finanzas_personales/model/item.dart';

part 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit(this.repository) : super(HomeInit());

  IHomeRepository repository;

  List<Item> gastos = [];
  List<Item> ingresos = [];

  void getData() {
    repository.getIngresos().listen((data) {
      ingresos = data;
      updateData();
    });

    repository.getGastos().listen((data) {
      gastos = data;
      updateData();
    });
  }

  void updateData() {
    double ingresosTotales = 0;
    ingresosTotales = ingresos.fold<double>(
      0,
      (prev, curr) => prev + curr.amount!,
    );

    double gastosTotales = 0;
    gastosTotales = gastos.fold<double>(0, (prev, curr) => prev + curr.amount!);

    double total = ingresosTotales - gastosTotales;

    List<Item> items = [...ingresos, ...gastos];

    items.sort((a, b) => a.date!.compareTo(b.date!));

    emit(HomeLoadData(ingresosTotales, gastosTotales, total, items));
  }
}
