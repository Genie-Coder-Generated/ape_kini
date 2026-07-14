import 'package:shop/domain/entities/shop_entity.dart';
import 'package:shop/view_models/shop_selection_cubit/shop_selection_cubit.dart';

extension ShopSelectionExtension on ShopSelectionCubit {
  ShopEntity? get selectedShop {
    final state = this.state;
    return state is ShopSelected ? state.shopEntity : null;
  }
}
