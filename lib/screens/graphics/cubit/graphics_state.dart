part of 'graphics_cubit.dart';

class GraphicsState {}

class GraphicsLoadData extends GraphicsState {
  List<DataGraphic> gastos;
  List<DataGraphic> ingresos;

  GraphicsLoadData(this.gastos, this.ingresos);
}
