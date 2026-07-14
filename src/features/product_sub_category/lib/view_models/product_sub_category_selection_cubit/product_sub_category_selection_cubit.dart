import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:product_sub_category/domain/entities/product_sub_category_entity.dart';
import 'package:get_it/get_it.dart';

import 'package:navigation_without_context/navigation_without_context.dart';

import 'package:product_sub_category/constants/product_sub_category_router_path_const.dart';

// ProductSubCategory selection state class
part 'product_sub_category_selection_state.dart';

// Start ProductSubCategory Selection Cubit from here
class ProductSubCategorySelectionCubit
    extends Cubit<ProductSubCategorySelectionState> implements Disposable {
  ProductSubCategorySelectionCubit() : super(ProductSubCategorySelectInitial());

  void selectProductSubCategory(
      {required ProductSubCategoryEntity productSubCategoryEntity}) {
    debugPrint(
        'SelectProductSubCategoryCubit | selectProductSubCategory | ${productSubCategoryEntity.toString()}');
    emit(ProductSubCategorySelected(productSubCategoryEntity));
  }

  void unSelectProductSubCategory() => emit(ProductSubCategoryUnSelect());

  // GetIt will automatically call this method when you clear/reset it
  @override
  Future<void> onDispose() async {
    close(); // Cleanly shuts down the BLoC stream
  }
}
