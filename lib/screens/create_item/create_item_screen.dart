import 'package:custom_design/custom_button.dart';
import 'package:custom_design/custom_input.dart';
import 'package:custom_design/custom_select.dart';
import 'package:finanzas_personales/model/item.dart';
import 'package:finanzas_personales/screens/create_item/cubit/create_item_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class CreateItemScreen extends StatefulWidget {
  const CreateItemScreen({this.item, super.key});

  final Item? item;

  @override
  State<CreateItemScreen> createState() => _CreateItemScreenState();
}

class _CreateItemScreenState extends State<CreateItemScreen> {
  void changeCategoryValue(String value) {
    setState(() {
      currentCategory = value;
    });
  }

  List<String> categoriesGasto = ["Comida", "Carro", "Casa"];
  List<String> categoriesIngreso = ["Sueldo", "Arriendos", "Inversiones"];
  String? currentCategory;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<CreateItemCubit, CreateItemState>(
      listener: (context, state) {
        if (state is CreateItemSuccess) {
          context.pop();
          ScaffoldMessenger.of(context)
            ..hideCurrentSnackBar()
            ..showSnackBar(SnackBar(content: Text("Item agregado")));
        }
        if (state is CreateItemError) {
          ScaffoldMessenger.of(context)
            ..hideCurrentSnackBar()
            ..showSnackBar(SnackBar(content: Text(state.error)));
        }
      },
      listenWhen: (oldState, newState) {
        if (newState is CreateItemSuccess || newState is CreateItemError) {
          return true;
        }
        return false;
      },
      buildWhen: (oldState, newState) {
        if (newState is CreateItemInit) {
          return true;
        }
        return false;
      },
      builder: (context, state) {
        String currentCategoryDefault =
            widget.item?.typeItem == TypeItem.INGRESO
                ? categoriesIngreso.first
                : categoriesGasto.first;
        return Scaffold(
          appBar: AppBar(
            title: Text(
              widget.item?.typeItem == TypeItem.INGRESO ? "Ingreso" : "Gasto",
            ),
            centerTitle: true,
          ),
          body: SafeArea(
            minimum: EdgeInsets.all(10),
            child: Stack(
              children: [
                Column(
                  children: [
                    SizedBox(height: 20),
                    CustomInput(
                      controller:
                          context.read<CreateItemCubit>().titleController,
                      label: "Título",
                      hint: "Cafe, Gasolina, Mercado",
                    ),
                    SizedBox(height: 20),
                    CustomInput(
                      controller:
                          context.read<CreateItemCubit>().detailController,
                      label: "Descripción",
                      hint: "Notas opcionales",
                    ),
                    SizedBox(height: 20),
                    CustomInput(
                      controller:
                          context.read<CreateItemCubit>().amountController,
                      label: "Monto",
                      hint: "",
                    ),
                    SizedBox(height: 20),
                    CustomSelect(
                      list:
                          widget.item?.typeItem == TypeItem.INGRESO
                              ? categoriesIngreso
                              : categoriesGasto,
                      value:
                          currentCategory != null
                              ? currentCategory!
                              : currentCategoryDefault,
                      onChanged: (value) {
                        changeCategoryValue(value);
                      },
                    ),
                  ],
                ),
                Column(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: MainAxisAlignment.end,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Center(
                      child: CustomButton(() {
                        context.read<CreateItemCubit>().createItem(
                          widget.item!.typeItem!,
                          currentCategory ?? currentCategoryDefault,
                        );
                      }, "Agregar"),
                    ),
                    SizedBox(height: 10),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
