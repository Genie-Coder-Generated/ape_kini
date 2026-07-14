import 'package:cart_item/domain/entities/cart_item_entity.dart';
import 'package:cart_item/view_models/cart_item_selection_cubit/cart_item_selection_cubit.dart';

extension CartItemSelectionExtension on CartItemSelectionCubit {
  CartItemEntity? get selectedCartItem {
    final state = this.state;
    return state is CartItemSelected ? state.cartItemEntity : null;
  }
}
