part of 'create_item_cubit.dart';

sealed class CreateItemState {
  CreateItemState();
}

final class CreateItemSuccess extends CreateItemState {
  CreateItemSuccess();
}

final class CreateItemInit extends CreateItemState {
  CreateItemInit();
}

final class CreateItemError extends CreateItemState {
  CreateItemError(this.error);
  String error;
}
