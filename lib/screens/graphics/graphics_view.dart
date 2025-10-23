import 'package:custom_design/custom_text.dart';
import 'package:finanzas_personales/screens/graphics/cubit/graphics_cubit.dart';
import 'package:finanzas_personales/screens/graphics/data_graphic.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

class GraphicsView extends StatefulWidget {
  const GraphicsView({super.key});

  @override
  State<GraphicsView> createState() => _GraphicsViewState();
}

class _GraphicsViewState extends State<GraphicsView> {
  @override
  void initState() {
    context.read<GraphicsCubit>().getData();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<GraphicsCubit, GraphicsState>(
      listener: (context, state) {},
      buildWhen: (oldState, newState) {
        if (newState is GraphicsLoadData) {
          return true;
        }
        return false;
      },
      builder: (context, state) {
        if (state is GraphicsLoadData) {
          return Scaffold(
            body: SafeArea(
              child: Column(
                children: [
                  CustomText.title("Ingresos"),
                  SfCircularChart(
                    series: <CircularSeries>[
                      PieSeries<DataGraphic, String>(
                        dataSource: state.ingresos,
                        pointColorMapper: (DataGraphic data, _) => data.color,
                        xValueMapper: (DataGraphic data, _) => data.category,
                        yValueMapper: (DataGraphic data, _) => data.amount,
                        dataLabelMapper:
                            (DataGraphic data, int index) => data.category,
                        explode: true,
                        startAngle: 90,
                        endAngle: 90,
                        dataLabelSettings: const DataLabelSettings(
                          isVisible: true,
                        ),
                      ),
                    ],
                  ),

                  CustomText.title("Gastos"),
                  SfCircularChart(
                    series: <CircularSeries>[
                      PieSeries<DataGraphic, String>(
                        dataSource: state.gastos,
                        pointColorMapper: (DataGraphic data, _) => data.color,
                        xValueMapper: (DataGraphic data, _) => data.category,
                        yValueMapper: (DataGraphic data, _) => data.amount,
                        dataLabelMapper:
                            (DataGraphic data, int index) => data.category,
                        explode: true,
                        startAngle: 90,
                        endAngle: 90,
                        dataLabelSettings: const DataLabelSettings(
                          isVisible: true,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        } else {
          return SizedBox();
        }
      },
    );
  }
}
