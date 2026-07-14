import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:cart/cart.dart';
import 'package:cart/applications/data/models/cart_delete_data.dart';
import 'package:cart/applications/managers/cart_data_manager.dart';
import 'package:cart/applications/data/builders/i_builder/i_cart_data_builder.dart';
import 'package:cart/applications/managers/cart_form_manager.dart';
import 'package:cart/domain/entities/cart_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:submission_state/submission_state.dart';
import 'package:flutter/foundation.dart';

part 'cart_delete_state.dart';

class CartDeleteCubit extends Cubit<CartDeleteState> {
  CartDeleteCubit({
    required this.cartFormManager,
    required this.cartDataBuilder,
    required this.cartDataManager,
  }) : super(const CartDeleteState());

  final CartFormManager cartFormManager;
  final CartDataManager cartDataManager;
  final ICartDataBuilder cartDataBuilder;

  /// Entrypoint 1: Form-Based Deletion (Uses active form manager cubit instances)
  Future<void> deleteCartFromForm({
    required String cartId,
  }) async {
    await deleteCart(
      cartId: cartId,
    );
  }

  /// Entrypoint 2: Direct List-Item Deletion (Passes entity down directly from UI row item context)
  Future<void> deleteCartByEntity({
    required CartEntity cartEntity,
  }) async {
    await deleteCart(
      cartId: cartEntity.id,
    );
  }

  /// 🔐 Core Private Worker Method (Handles actual deletion sequencing)
  Future<void> deleteCart({
    required String? cartId,
  }) async {
    final CartDeleteData? deleteData = _buildCartDeleteData(
      cartId: cartId,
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
        // 1. Erase Cart document data
        cartDataManager.deleteCartInfo(
          cartDeleteData: deleteData,
        ),
      ]);

      emit(state.copyWith(formStatus: SubmissionSuccess()));
    } catch (e) {
      debugPrint('CartDeleteCubit | deleteCart | error: $e');
      emit(state.copyWith(
          formStatus: const SubmissionFailed('Deletion failed.')));
    }
  }

  CartDeleteData? _buildCartDeleteData({
    required String? cartId,
  }) {
    return cartDataBuilder.buildDeleteData(
      cartId: cartId,
    );
  }
}
