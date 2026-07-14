import 'package:cart/domain/entities/cart_entity.dart';
import 'package:cart/view_models/cart_selection_cubit/cart_selection_cubit.dart';

extension CartSelectionExtension on CartSelectionCubit {
  CartEntity? get selectedCart {
    final state = this.state;
    return state is CartSelected ? state.cartEntity : null;
  }
}
