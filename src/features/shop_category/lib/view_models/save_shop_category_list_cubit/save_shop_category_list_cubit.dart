import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import 'package:shop_category/shop_category.dart';
import 'package:shop_category/applications/managers/shop_category_data_manager.dart';
import 'package:shop_category/domain/entities/shop_category_entity.dart';
import 'package:shop_category/applications/data/models/shop_category_form_data.dart';

// ShopCategory save list item state
part 'save_shop_category_list_state.dart';

// Start ShopCategory Save List Item Cubit from here
class SaveShopCategoryListCubit extends Cubit<SaveShopCategoryListState> {
  SaveShopCategoryListCubit({
    required this.shopCategoryDataManager,
  }) : super(SaveShopCategoryListInitial());

  final ShopCategoryDataManager shopCategoryDataManager;

  Future<void> saveShopCategories(
      {required List<ShopCategoryEntity> shopCategories}) async {
    emit(ShopCategoryListSaving());

    for (var shopCategoryEntity in shopCategories) {
      emit(ShopCategorySaving());

      final ShopCategoryFormData shopCategoryFormData = ShopCategoryFormData(
        shopCategoryEntity: shopCategoryEntity,
      );

      shopCategoryDataManager.saveShopCategoryInfo(
          shopCategoryFormData: shopCategoryFormData);
    }

    emit(ShopCategoryListSaved());
  }
}
