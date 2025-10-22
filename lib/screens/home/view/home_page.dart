import 'package:custom_design/custom_text.dart';
import 'package:finanzas_personales/model/item.dart';
import 'package:finanzas_personales/screens/home/cubit/home_cubit.dart';
import 'package:finanzas_personales/screens/util/currency.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    context.read<HomeCubit>().getData();
    super.initState();
  }

  @override
  void didChangeDependencies() {
    // TODO: implement didChangeDependencies
    super.didChangeDependencies();
  }

  @override
  void didUpdateWidget(covariant HomePage oldWidget) {
    context.read<HomeCubit>().getData();
    super.didUpdateWidget(oldWidget);
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<HomeCubit, HomeState>(
      listener: (context, state) {},
      builder: (context, state) {
        if (state is HomeLoadData) {
          return Scaffold(
            appBar: AppBar(
              title: const Text('Home'),
              actions: <Widget>[
                IconButton(
                  key: const Key('homePage_logout_iconButton'),
                  icon: const Icon(Icons.exit_to_app),
                  onPressed: () {},
                ),
              ],
            ),
            body: SafeArea(
              child: Stack(
                children: [
                  Column(
                    children: [
                      Card(
                        margin: EdgeInsets.all(20),
                        child: Container(
                          width: double.infinity,
                          margin: EdgeInsets.all(20),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  CustomText.title("Balance Actual: "),
                                  CustomText.title(toMoney(state.total)),
                                ],
                              ),
                              Row(
                                children: [
                                  CustomText.subtitle(
                                    "Ingresos: ",
                                    color: Colors.green,
                                  ),
                                  CustomText.subtitle(
                                    toMoney(state.ingresos),
                                    color: Colors.green,
                                  ),
                                ],
                              ),
                              Row(
                                children: [
                                  CustomText.subtitle(
                                    "Gastos: ",
                                    color: Colors.red,
                                  ),
                                  CustomText.subtitle(
                                    toMoney(state.gastos),
                                    color: Colors.red,
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          InkWell(
                            onTap: () {
                              context.push(
                                "/createItem",
                                extra: Item(typeItem: TypeItem.INGRESO),
                              );
                            },
                            child: Card(
                              child: Container(
                                height: 80,
                                width: 180,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(12),
                                  gradient: LinearGradient(
                                    colors: [
                                      Color(0xFF40c49b),
                                      Color(0xFF35abc5),
                                      Color(0xFF2291eb),
                                    ],
                                    begin: Alignment.topLeft,
                                    end: Alignment.bottomRight,
                                  ),
                                ),
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceEvenly,
                                  mainAxisSize: MainAxisSize.max,
                                  children: [
                                    Icon(
                                      Icons.attach_money_outlined,
                                      color: Colors.white,
                                    ),
                                    CustomText.subtitle(
                                      "Registrar Ingreso",
                                      color: Colors.white,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          InkWell(
                            onTap: () {
                              context.push(
                                "/createItem",
                                extra: Item(typeItem: TypeItem.GASTO),
                              );
                            },
                            child: Card(
                              child: Container(
                                height: 80,
                                width: 180,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(12),
                                  gradient: LinearGradient(
                                    colors: [
                                      Color(0xFFF36653),
                                      Color(0xFFe65a58),
                                      Color(0xFFd84f5e),
                                    ],
                                    begin: Alignment.topLeft,
                                    end: Alignment.bottomRight,
                                  ),
                                ),
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceEvenly,
                                  mainAxisSize: MainAxisSize.max,
                                  children: [
                                    Icon(
                                      Icons.credit_card,
                                      color: Colors.white,
                                    ),
                                    CustomText.subtitle(
                                      "Registrar Gasto",
                                      color: Colors.white,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 20),
                      CustomText.title("Ultimos movimientos"),
                      SizedBox(height: 10),
                      Expanded(
                        child: SingleChildScrollView(
                          child: Column(
                            children: [
                              ListView.builder(
                                reverse: true,
                                shrinkWrap: true,
                                physics: NeverScrollableScrollPhysics(),
                                itemCount: state.items.length,
                                itemBuilder:
                                    (context, index) => Card(
                                      margin: EdgeInsets.all(10),

                                      child: Padding(
                                        padding: const EdgeInsets.all(20.0),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.max,
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                CustomText.subtitle(
                                                  state.items[index].title ??
                                                      '',
                                                ),
                                                CustomText.label(
                                                  state.items[index].detail ??
                                                      '',
                                                ),
                                              ],
                                            ),
                                            CustomText.title(
                                              toMoney(
                                                state.items[index].amount ?? 0,
                                              ),
                                              color:
                                                  state.items[index].typeItem ==
                                                          TypeItem.INGRESO
                                                      ? Colors.green
                                                      : Colors.red,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                              ),
                            ],
                          ),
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
