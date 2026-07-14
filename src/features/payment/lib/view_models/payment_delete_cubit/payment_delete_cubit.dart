import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:payment/payment.dart';
import 'package:payment/applications/data/models/payment_delete_data.dart';
import 'package:payment/applications/managers/payment_data_manager.dart';
import 'package:payment/applications/data/builders/i_builder/i_payment_data_builder.dart';
import 'package:payment/applications/managers/payment_form_manager.dart';
import 'package:payment/domain/entities/payment_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:submission_state/submission_state.dart';
import 'package:flutter/foundation.dart';

part 'payment_delete_state.dart';

class PaymentDeleteCubit extends Cubit<PaymentDeleteState> {
  PaymentDeleteCubit({
    required this.paymentFormManager,
    required this.paymentDataBuilder,
    required this.paymentDataManager,
  }) : super(const PaymentDeleteState());

  final PaymentFormManager paymentFormManager;
  final PaymentDataManager paymentDataManager;
  final IPaymentDataBuilder paymentDataBuilder;

  /// Entrypoint 1: Form-Based Deletion (Uses active form manager cubit instances)
  Future<void> deletePaymentFromForm({
    required String paymentId,
  }) async {
    await deletePayment(
      paymentId: paymentId,
    );
  }

  /// Entrypoint 2: Direct List-Item Deletion (Passes entity down directly from UI row item context)
  Future<void> deletePaymentByEntity({
    required PaymentEntity paymentEntity,
  }) async {
    await deletePayment(
      paymentId: paymentEntity.id,
    );
  }

  /// 🔐 Core Private Worker Method (Handles actual deletion sequencing)
  Future<void> deletePayment({
    required String? paymentId,
  }) async {
    final PaymentDeleteData? deleteData = _buildPaymentDeleteData(
      paymentId: paymentId,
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
        // 1. Erase Payment document data
        paymentDataManager.deletePaymentInfo(
          paymentDeleteData: deleteData,
        ),
      ]);

      emit(state.copyWith(formStatus: SubmissionSuccess()));
    } catch (e) {
      debugPrint('PaymentDeleteCubit | deletePayment | error: $e');
      emit(state.copyWith(
          formStatus: const SubmissionFailed('Deletion failed.')));
    }
  }

  PaymentDeleteData? _buildPaymentDeleteData({
    required String? paymentId,
  }) {
    return paymentDataBuilder.buildDeleteData(
      paymentId: paymentId,
    );
  }
}
