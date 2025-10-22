part of 'home_cubit.dart';

class HomeState {}

class HomeInit extends HomeState {}

class HomeLoadData extends HomeState {
  double ingresos, gastos, total;
  List<Item> items;

  HomeLoadData(this.ingresos, this.gastos, this.total, this.items);
}
