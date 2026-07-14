import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:shop_profile/domain/entities/shop_profile_entity.dart';
import 'package:shop_profile/applications/data/models/shop_profile_list_query.dart';
import 'package:shop_profile/shop_profile.dart';

// ----- ShopProfile List Cubit state ------
part 'shop_profile_list_state.dart';

// ShopProfile List Cubit
class ShopProfileListCubit extends Cubit<ShopProfileListState> {
  ShopProfileListCubit({required this.getStreamAllShopProfiles})
      : super(ShopProfileListInitial());

  final GetStreamAllShopProfiles getStreamAllShopProfiles;

  // -------- Load Stream ShopProfile List --------
  void loadAllShopProfiles() {
    debugPrint('ShopProfileCubit | loadAllShopProfiles | ');
    getStreamAllShopProfiles.loadStreamData(
      params: ShopProfileListQuery(),
      onLoading: () => emit(ShopProfileListLoading()),
      onEmpty: () => emit(ShopProfileListEmpty()),
      onSuccess: (shopProfileList) =>
          emit(ShopProfileListLoaded(shopProfileList: shopProfileList)),
      onFailed: (message) =>
          emit(ShopProfileListLoadingFailed(message: message)),
    );
  }
}
