import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:product_category/domain/entities/product_category_entity.dart';
import 'package:get_it/get_it.dart';

import 'package:navigation_without_context/navigation_without_context.dart';

import 'package:product_category/constants/product_category_router_path_const.dart';

// ProductCategory selection state class
part 'product_category_selection_state.dart';

// Start ProductCategory Selection Cubit from here
class ProductCategorySelectionCubit extends Cubit<ProductCategorySelectionState>
    implements Disposable {
  ProductCategorySelectionCubit() : super(ProductCategorySelectInitial());

  void selectProductCategory(
      {required ProductCategoryEntity productCategoryEntity}) {
    debugPrint(
        'SelectProductCategoryCubit | selectProductCategory | ${productCategoryEntity.toString()}');
    emit(ProductCategorySelected(productCategoryEntity));
  }

  void unSelectProductCategory() => emit(ProductCategoryUnSelect());

  // GetIt will automatically call this method when you clear/reset it
  @override
  Future<void> onDispose() async {
    close(); // Cleanly shuts down the BLoC stream
  }
}
