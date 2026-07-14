import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:cart_item/cart_item.dart';
import 'package:cart_item/applications/data/models/cart_item_delete_data.dart';
import 'package:cart_item/applications/managers/cart_item_data_manager.dart';
import 'package:cart_item/applications/data/builders/i_builder/i_cart_item_data_builder.dart';
import 'package:cart_item/applications/managers/cart_item_form_manager.dart';
import 'package:cart_item/domain/entities/cart_item_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:submission_state/submission_state.dart';
import 'package:flutter/foundation.dart';

part 'cart_item_delete_state.dart';

class CartItemDeleteCubit extends Cubit<CartItemDeleteState> {
  CartItemDeleteCubit({
    required this.cartItemFormManager,
    required this.cartItemDataBuilder,
    required this.cartItemDataManager,
    required this.shopSelectionCubit,
  }) : super(const CartItemDeleteState());

  final CartItemFormManager cartItemFormManager;
  final CartItemDataManager cartItemDataManager;
  final ICartItemDataBuilder cartItemDataBuilder;

  final ShopSelectionCubit shopSelectionCubit;

  /// Entrypoint 1: Form-Based Deletion (Uses active form manager cubit instances)
  Future<void> deleteCartItemFromForm({
    required String cartItemId,
  }) async {
    await deleteCartItem(
      cartItemId: cartItemId,
    );
  }

  /// Entrypoint 2: Direct List-Item Deletion (Passes entity down directly from UI row item context)
  Future<void> deleteCartItemByEntity({
    required CartItemEntity cartItemEntity,
  }) async {
    await deleteCartItem(
      cartItemId: cartItemEntity.id,
    );
  }

  /// 🔐 Core Private Worker Method (Handles actual deletion sequencing)
  Future<void> deleteCartItem({
    required String? cartItemId,
  }) async {
    final CartItemDeleteData? deleteData = _buildCartItemDeleteData(
      cartItemId: cartItemId,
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
        // 1. Erase CartItem document data
        cartItemDataManager.deleteCartItemInfo(
          cartItemDeleteData: deleteData,
        ),
      ]);

      emit(state.copyWith(formStatus: SubmissionSuccess()));
    } catch (e) {
      debugPrint('CartItemDeleteCubit | deleteCartItem | error: $e');
      emit(state.copyWith(
          formStatus: const SubmissionFailed('Deletion failed.')));
    }
  }

  CartItemDeleteData? _buildCartItemDeleteData({
    required String? cartItemId,
  }) {
    final String? shopId = shopSelectionCubit.selectedShop?.id;

    return cartItemDataBuilder.buildDeleteData(
      cartItemId: cartItemId,
      shopId: shopId,
    );
  }
}
