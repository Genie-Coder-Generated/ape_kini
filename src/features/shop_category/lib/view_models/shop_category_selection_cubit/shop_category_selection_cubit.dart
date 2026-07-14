import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:shop_category/domain/entities/shop_category_entity.dart';
import 'package:get_it/get_it.dart';

import 'package:navigation_without_context/navigation_without_context.dart';

import 'package:shop_category/constants/shop_category_router_path_const.dart';

// ShopCategory selection state class
part 'shop_category_selection_state.dart';

// Start ShopCategory Selection Cubit from here
class ShopCategorySelectionCubit extends Cubit<ShopCategorySelectionState>
    implements Disposable {
  ShopCategorySelectionCubit() : super(ShopCategorySelectInitial());

  void selectShopCategory({required ShopCategoryEntity shopCategoryEntity}) {
    debugPrint(
        'SelectShopCategoryCubit | selectShopCategory | ${shopCategoryEntity.toString()}');
    emit(ShopCategorySelected(shopCategoryEntity));
  }

  void unSelectShopCategory() => emit(ShopCategoryUnSelect());

  // GetIt will automatically call this method when you clear/reset it
  @override
  Future<void> onDispose() async {
    close(); // Cleanly shuts down the BLoC stream
  }
}
