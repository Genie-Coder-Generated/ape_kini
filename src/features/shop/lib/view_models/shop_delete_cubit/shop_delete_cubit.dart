import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shop/shop.dart';
import 'package:shop/applications/data/models/shop_delete_data.dart';
import 'package:shop/applications/managers/shop_data_manager.dart';
import 'package:shop/applications/data/builders/i_builder/i_shop_data_builder.dart';
import 'package:shop/applications/managers/shop_form_manager.dart';
import 'package:shop/domain/entities/shop_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:submission_state/submission_state.dart';
import 'package:flutter/foundation.dart';

part 'shop_delete_state.dart';

class ShopDeleteCubit extends Cubit<ShopDeleteState> {
  ShopDeleteCubit({
    required this.shopFormManager,
    required this.shopDataBuilder,
    required this.shopDataManager,
  }) : super(const ShopDeleteState());

  final ShopFormManager shopFormManager;
  final ShopDataManager shopDataManager;
  final IShopDataBuilder shopDataBuilder;

  /// Entrypoint 1: Form-Based Deletion (Uses active form manager cubit instances)
  Future<void> deleteShopFromForm({
    required String shopId,
  }) async {
    await deleteShop(
      shopId: shopId,
    );
  }

  /// Entrypoint 2: Direct List-Item Deletion (Passes entity down directly from UI row item context)
  Future<void> deleteShopByEntity({
    required ShopEntity shopEntity,
  }) async {
    await deleteShop(
      shopId: shopEntity.id,
    );
  }

  /// 🔐 Core Private Worker Method (Handles actual deletion sequencing)
  Future<void> deleteShop({
    required String? shopId,
  }) async {
    final ShopDeleteData? deleteData = _buildShopDeleteData(
      shopId: shopId,
    );

    if (deleteData == null) {
      emit(state.copyWith(
          formStatus:
              const SubmissionFailed('Missing required data identifiers.')));
      return;
    }

    emit(state.copyWith(formStatus: FormSubmitting()));

    try {
      await Future.wait([
        // 1. Erase Shop document data
        shopDataManager.deleteShopInfo(
          shopDeleteData: deleteData,
        ),
      ]);

      emit(state.copyWith(formStatus: SubmissionSuccess()));
    } catch (e) {
      debugPrint('ShopDeleteCubit | deleteShop | error: $e');
      emit(state.copyWith(
          formStatus: const SubmissionFailed('Deletion failed.')));
    }
  }

  ShopDeleteData? _buildShopDeleteData({
    required String? shopId,
  }) {
    return shopDataBuilder.buildDeleteData(
      shopId: shopId,
    );
  }
}
