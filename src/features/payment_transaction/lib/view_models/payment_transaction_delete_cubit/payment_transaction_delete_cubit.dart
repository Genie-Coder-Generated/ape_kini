import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:payment_transaction/payment_transaction.dart';
import 'package:payment_transaction/applications/data/models/payment_transaction_delete_data.dart';
import 'package:payment_transaction/applications/managers/payment_transaction_data_manager.dart';
import 'package:payment_transaction/applications/data/builders/i_builder/i_payment_transaction_data_builder.dart';
import 'package:payment_transaction/applications/managers/payment_transaction_form_manager.dart';
import 'package:payment_transaction/domain/entities/payment_transaction_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:submission_state/submission_state.dart';
import 'package:flutter/foundation.dart';

part 'payment_transaction_delete_state.dart';

class PaymentTransactionDeleteCubit
    extends Cubit<PaymentTransactionDeleteState> {
  PaymentTransactionDeleteCubit({
    required this.paymentTransactionFormManager,
    required this.paymentTransactionDataBuilder,
    required this.paymentTransactionDataManager,
    required this.paymentSelectionCubit,
  }) : super(const PaymentTransactionDeleteState());

  final PaymentTransactionFormManager paymentTransactionFormManager;
  final PaymentTransactionDataManager paymentTransactionDataManager;
  final IPaymentTransactionDataBuilder paymentTransactionDataBuilder;

  final PaymentSelectionCubit paymentSelectionCubit;

  /// Entrypoint 1: Form-Based Deletion (Uses active form manager cubit instances)
  Future<void> deletePaymentTransactionFromForm({
    required String paymentTransactionId,
  }) async {
    await deletePaymentTransaction(
      paymentTransactionId: paymentTransactionId,
    );
  }

  /// Entrypoint 2: Direct List-Item Deletion (Passes entity down directly from UI row item context)
  Future<void> deletePaymentTransactionByEntity({
    required PaymentTransactionEntity paymentTransactionEntity,
  }) async {
    await deletePaymentTransaction(
      paymentTransactionId: paymentTransactionEntity.id,
    );
  }

  /// 🔐 Core Private Worker Method (Handles actual deletion sequencing)
  Future<void> deletePaymentTransaction({
    required String? paymentTransactionId,
  }) async {
    final PaymentTransactionDeleteData? deleteData =
        _buildPaymentTransactionDeleteData(
      paymentTransactionId: paymentTransactionId,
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
        // 1. Erase PaymentTransaction document data
        paymentTransactionDataManager.deletePaymentTransactionInfo(
          paymentTransactionDeleteData: deleteData,
        ),
      ]);

      emit(state.copyWith(formStatus: SubmissionSuccess()));
    } catch (e) {
      debugPrint(
          'PaymentTransactionDeleteCubit | deletePaymentTransaction | error: $e');
      emit(state.copyWith(
          formStatus: const SubmissionFailed('Deletion failed.')));
    }
  }

  PaymentTransactionDeleteData? _buildPaymentTransactionDeleteData({
    required String? paymentTransactionId,
  }) {
    final String? paymentId = paymentSelectionCubit.selectedPayment?.id;

    return paymentTransactionDataBuilder.buildDeleteData(
      paymentTransactionId: paymentTransactionId,
      paymentId: paymentId,
    );
  }
}
