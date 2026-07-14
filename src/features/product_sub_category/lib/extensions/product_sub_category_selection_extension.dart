import 'package:product_sub_category/domain/entities/product_sub_category_entity.dart';
import 'package:product_sub_category/view_models/product_sub_category_selection_cubit/product_sub_category_selection_cubit.dart';

extension ProductSubCategorySelectionExtension
    on ProductSubCategorySelectionCubit {
  ProductSubCategoryEntity? get selectedProductSubCategory {
    final state = this.state;
    return state is ProductSubCategorySelected
        ? state.productSubCategoryEntity
        : null;
  }
}
