import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:payment_ref/payment_ref.dart';
import 'package:payment_ref/applications/data/models/payment_ref_delete_data.dart';
import 'package:payment_ref/applications/managers/payment_ref_data_manager.dart';
import 'package:payment_ref/applications/data/builders/i_builder/i_payment_ref_data_builder.dart';
import 'package:payment_ref/applications/managers/payment_ref_form_manager.dart';
import 'package:payment_ref/domain/entities/payment_ref_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:submission_state/submission_state.dart';
import 'package:flutter/foundation.dart';

part 'payment_ref_delete_state.dart';

class PaymentRefDeleteCubit extends Cubit<PaymentRefDeleteState> {
  PaymentRefDeleteCubit({
    required this.paymentRefFormManager,
    required this.paymentRefDataBuilder,
    required this.paymentRefDataManager,
    required this.shopSelectionCubit,
  }) : super(const PaymentRefDeleteState());

  final PaymentRefFormManager paymentRefFormManager;
  final PaymentRefDataManager paymentRefDataManager;
  final IPaymentRefDataBuilder paymentRefDataBuilder;

  final ShopSelectionCubit shopSelectionCubit;

  /// Entrypoint 1: Form-Based Deletion (Uses active form manager cubit instances)
  Future<void> deletePaymentRefFromForm({
    required String paymentRefId,
  }) async {
    await deletePaymentRef(
      paymentRefId: paymentRefId,
    );
  }

  /// Entrypoint 2: Direct List-Item Deletion (Passes entity down directly from UI row item context)
  Future<void> deletePaymentRefByEntity({
    required PaymentRefEntity paymentRefEntity,
  }) async {
    await deletePaymentRef(
      paymentRefId: paymentRefEntity.id,
    );
  }

  /// 🔐 Core Private Worker Method (Handles actual deletion sequencing)
  Future<void> deletePaymentRef({
    required String? paymentRefId,
  }) async {
    final PaymentRefDeleteData? deleteData = _buildPaymentRefDeleteData(
      paymentRefId: paymentRefId,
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
        // 1. Erase PaymentRef document data
        paymentRefDataManager.deletePaymentRefInfo(
          paymentRefDeleteData: deleteData,
        ),
      ]);

      emit(state.copyWith(formStatus: SubmissionSuccess()));
    } catch (e) {
      debugPrint('PaymentRefDeleteCubit | deletePaymentRef | error: $e');
      emit(state.copyWith(
          formStatus: const SubmissionFailed('Deletion failed.')));
    }
  }

  PaymentRefDeleteData? _buildPaymentRefDeleteData({
    required String? paymentRefId,
  }) {
    final String? shopId = shopSelectionCubit.selectedShop?.id;

    return paymentRefDataBuilder.buildDeleteData(
      paymentRefId: paymentRefId,
      shopId: shopId,
    );
  }
}
