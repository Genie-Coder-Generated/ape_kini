import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:shop_profile/domain/entities/shop_profile_entity.dart';
import 'package:get_it/get_it.dart';

import 'package:navigation_without_context/navigation_without_context.dart';

import 'package:shop_profile/constants/shop_profile_router_path_const.dart';

// ShopProfile selection state class
part 'shop_profile_selection_state.dart';

// Start ShopProfile Selection Cubit from here
class ShopProfileSelectionCubit extends Cubit<ShopProfileSelectionState>
    implements Disposable {
  ShopProfileSelectionCubit() : super(ShopProfileSelectInitial());

  void selectShopProfile({required ShopProfileEntity shopProfileEntity}) {
    debugPrint(
        'SelectShopProfileCubit | selectShopProfile | ${shopProfileEntity.toString()}');
    emit(ShopProfileSelected(shopProfileEntity));
  }

  void unSelectShopProfile() => emit(ShopProfileUnSelect());

  // GetIt will automatically call this method when you clear/reset it
  @override
  Future<void> onDispose() async {
    close(); // Cleanly shuts down the BLoC stream
  }
}
