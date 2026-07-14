import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import 'package:product_category/product_category.dart';
import 'package:product_category/applications/managers/product_category_data_manager.dart';
import 'package:product_category/domain/entities/product_category_entity.dart';
import 'package:product_category/applications/data/models/product_category_form_data.dart';

import 'package:shop_category/view_models/shop_category_selection_cubit/shop_category_selection_cubit.dart';

// ProductCategory save list item state
part 'save_product_category_list_state.dart';

// Start ProductCategory Save List Item Cubit from here
class SaveProductCategoryListCubit extends Cubit<SaveProductCategoryListState> {
  SaveProductCategoryListCubit({
    required this.productCategoryDataManager,
    required this.shopCategorySelectionCubit,
  }) : super(SaveProductCategoryListInitial());

  final ShopCategorySelectionCubit shopCategorySelectionCubit;

  final ProductCategoryDataManager productCategoryDataManager;

  Future<void> saveProductCategories(
      {required List<ProductCategoryEntity> productCategories}) async {
    emit(ProductCategoryListSaving());

    final String? shopCategoryId =
        shopCategorySelectionCubit.selectedShopCategory?.id;

    if (shopCategoryId == null || shopCategoryId.isEmpty) {
      emit(
          ProductCategorySubmissionFailed(message: 'Selection Data not Found'));
      return;
    }

    for (var productCategoryEntity in productCategories) {
      emit(ProductCategorySaving());

      final ProductCategoryFormData productCategoryFormData =
          ProductCategoryFormData(
        productCategoryEntity: productCategoryEntity,
        shopCategoryId: shopCategoryId,
      );

      productCategoryDataManager.saveProductCategoryInfo(
          productCategoryFormData: productCategoryFormData);
    }

    emit(ProductCategoryListSaved());
  }
}
