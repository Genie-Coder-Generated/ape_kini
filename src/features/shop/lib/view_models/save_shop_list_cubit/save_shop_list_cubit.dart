import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import 'package:shop/shop.dart';
import 'package:shop/applications/managers/shop_data_manager.dart';
import 'package:shop/domain/entities/shop_entity.dart';
import 'package:shop/applications/data/models/shop_form_data.dart';

// Shop save list item state
part 'save_shop_list_state.dart';

// Start Shop Save List Item Cubit from here
class SaveShopListCubit extends Cubit<SaveShopListState> {
  SaveShopListCubit({
    required this.shopDataManager,
  }) : super(SaveShopListInitial());

  final ShopDataManager shopDataManager;

  Future<void> saveShops({required List<ShopEntity> shops}) async {
    emit(ShopListSaving());

    for (var shopEntity in shops) {
      emit(ShopSaving());

      final ShopFormData shopFormData = ShopFormData(
        shopEntity: shopEntity,
      );

      shopDataManager.saveShopInfo(shopFormData: shopFormData);
    }

    emit(ShopListSaved());
  }
}
