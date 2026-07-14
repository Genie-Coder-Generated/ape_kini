import 'package:product_category/domain/entities/product_category_entity.dart';
import 'package:product_category/view_models/product_category_selection_cubit/product_category_selection_cubit.dart';

extension ProductCategorySelectionExtension on ProductCategorySelectionCubit {
  ProductCategoryEntity? get selectedProductCategory {
    final state = this.state;
    return state is ProductCategorySelected
        ? state.productCategoryEntity
        : null;
  }
}
