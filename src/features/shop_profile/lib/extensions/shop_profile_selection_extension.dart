import 'package:shop_profile/domain/entities/shop_profile_entity.dart';
import 'package:shop_profile/view_models/shop_profile_selection_cubit/shop_profile_selection_cubit.dart';

extension ShopProfileSelectionExtension on ShopProfileSelectionCubit {
  ShopProfileEntity? get selectedShopProfile {
    final state = this.state;
    return state is ShopProfileSelected ? state.shopProfileEntity : null;
  }
}
