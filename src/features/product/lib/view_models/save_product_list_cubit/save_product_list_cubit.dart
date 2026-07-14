import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import 'package:product/product.dart';
import 'package:product/applications/managers/product_data_manager.dart';
import 'package:product/domain/entities/product_entity.dart';
import 'package:product/applications/data/models/product_form_data.dart';

import 'package:shop/view_models/shop_selection_cubit/shop_selection_cubit.dart';

// Product save list item state
part 'save_product_list_state.dart';

// Start Product Save List Item Cubit from here
class SaveProductListCubit extends Cubit<SaveProductListState> {
  SaveProductListCubit({
    required this.productDataManager,
    required this.shopSelectionCubit,
  }) : super(SaveProductListInitial());

  final ShopSelectionCubit shopSelectionCubit;

  final ProductDataManager productDataManager;

  Future<void> saveProducts({required List<ProductEntity> products}) async {
    emit(ProductListSaving());

    final String? shopId = shopSelectionCubit.selectedShop?.id;

    if (shopId == null || shopId.isEmpty) {
      emit(ProductSubmissionFailed(message: 'Selection Data not Found'));
      return;
    }

    for (var productEntity in products) {
      emit(ProductSaving());

      final ProductFormData productFormData = ProductFormData(
        productEntity: productEntity,
        shopId: shopId,
      );

      productDataManager.saveProductInfo(productFormData: productFormData);
    }

    emit(ProductListSaved());
  }
}
