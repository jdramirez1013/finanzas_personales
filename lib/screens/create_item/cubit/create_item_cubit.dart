import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:finanzas_personales/data/create_item/repository/i_create_item_repository.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_masked_text2/flutter_masked_text2.dart';

import '../../../model/item.dart';

part 'create_item_state.dart';

class CreateItemCubit extends Cubit<CreateItemState> {
  CreateItemCubit(this.repository) : super(CreateItemInit());

  ICreateItemRepository repository;

  TextEditingController titleController = TextEditingController();
  TextEditingController detailController = TextEditingController();
  MoneyMaskedTextController amountController = MoneyMaskedTextController(
    leftSymbol: "\$ ",
  );

  Future<void> createItem(TypeItem type, String category) async {
    if (titleController.text == "") {
      emit(CreateItemError("El titulo es obligatorio"));
      return;
    }

    if (amountController.numberValue == 0.0) {
      emit(CreateItemError("El monto es obligatorio"));
      return;
    }

    Item item = Item(
      typeItem: type,
      title: titleController.text,
      detail: detailController.text,
      category: category,
      amount: amountController.numberValue,
    );

    await repository.createItem(item);

    emit(CreateItemSuccess());

    detailController.text = "";
    titleController.text = "";
    amountController.updateValue(0);
  }
}
