import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import 'package:shop_profile/shop_profile.dart';
import 'package:shop_profile/applications/managers/shop_profile_data_manager.dart';
import 'package:shop_profile/domain/entities/shop_profile_entity.dart';
import 'package:shop_profile/applications/data/models/shop_profile_form_data.dart';

// ShopProfile save list item state
part 'save_shop_profile_list_state.dart';

// Start ShopProfile Save List Item Cubit from here
class SaveShopProfileListCubit extends Cubit<SaveShopProfileListState> {
  SaveShopProfileListCubit({
    required this.shopProfileDataManager,
  }) : super(SaveShopProfileListInitial());

  final ShopProfileDataManager shopProfileDataManager;

  Future<void> saveShopProfiles(
      {required List<ShopProfileEntity> shopProfiles}) async {
    emit(ShopProfileListSaving());

    for (var shopProfileEntity in shopProfiles) {
      emit(ShopProfileSaving());

      final ShopProfileFormData shopProfileFormData = ShopProfileFormData(
        shopProfileEntity: shopProfileEntity,
      );

      shopProfileDataManager.saveShopProfileInfo(
          shopProfileFormData: shopProfileFormData);
    }

    emit(ShopProfileListSaved());
  }
}
