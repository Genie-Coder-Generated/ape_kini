import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import 'package:product_sub_category/product_sub_category.dart';
import 'package:product_sub_category/applications/managers/product_sub_category_data_manager.dart';
import 'package:product_sub_category/domain/entities/product_sub_category_entity.dart';
import 'package:product_sub_category/applications/data/models/product_sub_category_form_data.dart';

import 'package:shop_category/view_models/shop_category_selection_cubit/shop_category_selection_cubit.dart';

import 'package:product_category/view_models/product_category_selection_cubit/product_category_selection_cubit.dart';

// ProductSubCategory save list item state
part 'save_product_sub_category_list_state.dart';

// Start ProductSubCategory Save List Item Cubit from here
class SaveProductSubCategoryListCubit
    extends Cubit<SaveProductSubCategoryListState> {
  SaveProductSubCategoryListCubit({
    required this.productSubCategoryDataManager,
    required this.shopCategorySelectionCubit,
    required this.productCategorySelectionCubit,
  }) : super(SaveProductSubCategoryListInitial());

  final ShopCategorySelectionCubit shopCategorySelectionCubit;

  final ProductCategorySelectionCubit productCategorySelectionCubit;

  final ProductSubCategoryDataManager productSubCategoryDataManager;

  Future<void> saveProductSubCategories(
      {required List<ProductSubCategoryEntity> productSubCategories}) async {
    emit(ProductSubCategoryListSaving());

    final String? shopCategoryId =
        shopCategorySelectionCubit.selectedShopCategory?.id;
    final String? productCategoryId =
        productCategorySelectionCubit.selectedProductCategory?.id;

    if (shopCategoryId == null ||
        shopCategoryId.isEmpty ||
        productCategoryId == null ||
        productCategoryId.isEmpty) {
      emit(ProductSubCategorySubmissionFailed(
          message: 'Selection Data not Found'));
      return;
    }

    for (var productSubCategoryEntity in productSubCategories) {
      emit(ProductSubCategorySaving());

      final ProductSubCategoryFormData productSubCategoryFormData =
          ProductSubCategoryFormData(
        productSubCategoryEntity: productSubCategoryEntity,
        shopCategoryId: shopCategoryId,
        productCategoryId: productCategoryId,
      );

      productSubCategoryDataManager.saveProductSubCategoryInfo(
          productSubCategoryFormData: productSubCategoryFormData);
    }

    emit(ProductSubCategoryListSaved());
  }
}
