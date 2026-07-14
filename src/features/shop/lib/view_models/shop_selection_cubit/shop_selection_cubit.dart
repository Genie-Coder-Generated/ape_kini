import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:shop/domain/entities/shop_entity.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';

import 'package:navigation_without_context/navigation_without_context.dart';

import 'package:shop_home/constants/shop_home_router_path_const.dart';

// Shop selection state class
part 'shop_selection_state.dart';

// Start Shop Selection Cubit from here
class ShopSelectionCubit extends HydratedCubit<ShopSelectionState> {
  ShopSelectionCubit() : super(ShopSelectInitial());

  void selectShop({required ShopEntity shopEntity}) {
    debugPrint('SelectShopCubit | selectShop | ${shopEntity.toString()}');
    emit(ShopSelected(shopEntity));

    navigator
        .pushNamed(ShopHomeRouterPathConst.shopHomeBottomNavBarScreenRoute);
  }

  void unSelectShop() => emit(ShopUnSelect());

  @override
  ShopSelectionState? fromJson(Map<String, dynamic> json) {
    try {
      if (json['type'] == 'ShopSelected') {
        return ShopSelected(ShopEntity.fromJson(json['shop']));
      }
      return ShopUnSelect();
    } catch (e) {
      debugPrint('ShopSelectionCubit | fromJson error: $e');
      return ShopSelectInitial();
    }
  }

  @override
  Map<String, dynamic>? toJson(ShopSelectionState state) {
    if (state is ShopSelected) {
      return {
        'type': 'ShopSelected',
        'shop': state.shopEntity.toJson(),
      };
    }
    return null;
  }
}
