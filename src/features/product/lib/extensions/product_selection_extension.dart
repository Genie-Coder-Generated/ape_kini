import 'package:product/domain/entities/product_entity.dart';
import 'package:product/view_models/product_selection_cubit/product_selection_cubit.dart';

extension ProductSelectionExtension on ProductSelectionCubit {
  ProductEntity? get selectedProduct {
    final state = this.state;
    return state is ProductSelected ? state.productEntity : null;
  }
}
