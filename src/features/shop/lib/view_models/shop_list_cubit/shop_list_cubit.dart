import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:shop/domain/entities/shop_entity.dart';
import 'package:shop/applications/data/models/shop_list_query.dart';
import 'package:shop/shop.dart';

// ----- Shop List Cubit state ------
part 'shop_list_state.dart';

// Shop List Cubit
class ShopListCubit extends Cubit<ShopListState> {
  ShopListCubit({required this.getAllShops}) : super(ShopListInitial());

  final GetAllShops getAllShops;

  // One Time Load Shop List
  Future<void> loadAllShops() async {
    debugPrint('ShopCubit | loadAllShops | ');
    getAllShops.loadFutureData(
      params: ShopListQuery(),
      onLoading: () => emit(ShopListLoading()),
      onEmpty: () => emit(ShopListEmpty()),
      onSuccess: (shopList) => emit(ShopListLoaded(shopList: shopList)),
      onFailed: (message) => emit(ShopListLoadingFailed(message: message)),
    );
  }
}
