import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:re_payment/re_payment.dart';
import 'package:re_payment/applications/data/models/re_payment_delete_data.dart';
import 'package:re_payment/applications/managers/re_payment_data_manager.dart';
import 'package:re_payment/applications/data/builders/i_builder/i_re_payment_data_builder.dart';
import 'package:re_payment/applications/managers/re_payment_form_manager.dart';
import 'package:re_payment/domain/entities/re_payment_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:submission_state/submission_state.dart';
import 'package:flutter/foundation.dart';

import 'package:re_payment/applications/managers/re_payment_image_state_manager.dart';

part 're_payment_delete_state.dart';

class RePaymentDeleteCubit extends Cubit<RePaymentDeleteState> {
  RePaymentDeleteCubit({
    required this.rePaymentFormManager,
    required this.rePaymentDataBuilder,
    required this.rePaymentDataManager,
    required this.rePaymentImageStateManager,
    required this.shopSelectionCubit,
    required this.customerSelectionCubit,
  }) : super(const RePaymentDeleteState());

  final RePaymentFormManager rePaymentFormManager;
  final RePaymentDataManager rePaymentDataManager;
  final IRePaymentDataBuilder rePaymentDataBuilder;

  final RePaymentImageStateManager rePaymentImageStateManager;

  final ShopSelectionCubit shopSelectionCubit;

  final CustomerSelectionCubit customerSelectionCubit;

  ImageFieldCubit get receiptUrlFieldCubit =>
      rePaymentFormManager.receiptUrlCubit;

  /// Entrypoint 1: Form-Based Deletion (Uses active form manager cubit instances)
  Future<void> deleteRePaymentFromForm({
    required String rePaymentId,
  }) async {
    await deleteRePayment(
      rePaymentId: rePaymentId,
      receiptUrl: receiptUrlFieldCubit.state.imageUrl,
      receiptUrlCubit: receiptUrlFieldCubit,
    );
  }

  /// Entrypoint 2: Direct List-Item Deletion (Passes entity down directly from UI row item context)
  Future<void> deleteRePaymentByEntity({
    required RePaymentEntity rePaymentEntity,
  }) async {
    await deleteRePayment(
      rePaymentId: rePaymentEntity.id,
      receiptUrl: rePaymentEntity.receiptUrl,
    );
  }

  /// 🔐 Core Private Worker Method (Handles actual deletion sequencing)
  Future<void> deleteRePayment({
    required String? rePaymentId,
    String? receiptUrl,
    ImageFieldCubit? receiptUrlCubit,
  }) async {
    final RePaymentDeleteData? deleteData = _buildRePaymentDeleteData(
      rePaymentId: rePaymentId,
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
        // 1. Erase RePayment document data
        rePaymentDataManager.deleteRePaymentInfo(
          rePaymentDeleteData: deleteData,
        ),

        // 2. Clean up RePayment Images

        rePaymentImageStateManager.deleteImage(
          imgUrl: receiptUrl,
          cubit: receiptUrlCubit,
        ),
      ]);

      emit(state.copyWith(formStatus: SubmissionSuccess()));
    } catch (e) {
      debugPrint('RePaymentDeleteCubit | deleteRePayment | error: $e');
      emit(state.copyWith(
          formStatus: const SubmissionFailed('Deletion failed.')));
    }
  }

  RePaymentDeleteData? _buildRePaymentDeleteData({
    required String? rePaymentId,
  }) {
    final String? shopId = shopSelectionCubit.selectedShop?.id;
    final String? customerId = customerSelectionCubit.selectedCustomer?.id;

    return rePaymentDataBuilder.buildDeleteData(
      rePaymentId: rePaymentId,
      shopId: shopId,
      customerId: customerId,
    );
  }
}
