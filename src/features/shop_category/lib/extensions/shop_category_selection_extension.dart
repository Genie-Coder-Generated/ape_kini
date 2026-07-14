import 'package:shop_category/domain/entities/shop_category_entity.dart';
import 'package:shop_category/view_models/shop_category_selection_cubit/shop_category_selection_cubit.dart';

extension ShopCategorySelectionExtension on ShopCategorySelectionCubit {
  ShopCategoryEntity? get selectedShopCategory {
    final state = this.state;
    return state is ShopCategorySelected ? state.shopCategoryEntity : null;
  }
}
