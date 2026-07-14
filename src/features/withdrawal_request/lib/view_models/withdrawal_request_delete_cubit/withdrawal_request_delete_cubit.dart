import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:withdrawal_request/withdrawal_request.dart';
import 'package:withdrawal_request/applications/data/models/withdrawal_request_delete_data.dart';
import 'package:withdrawal_request/applications/managers/withdrawal_request_data_manager.dart';
import 'package:withdrawal_request/applications/data/builders/i_builder/i_withdrawal_request_data_builder.dart';
import 'package:withdrawal_request/applications/managers/withdrawal_request_form_manager.dart';
import 'package:withdrawal_request/domain/entities/withdrawal_request_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:submission_state/submission_state.dart';
import 'package:flutter/foundation.dart';

part 'withdrawal_request_delete_state.dart';

class WithdrawalRequestDeleteCubit extends Cubit<WithdrawalRequestDeleteState> {
  WithdrawalRequestDeleteCubit({
    required this.withdrawalRequestFormManager,
    required this.withdrawalRequestDataBuilder,
    required this.withdrawalRequestDataManager,
  }) : super(const WithdrawalRequestDeleteState());

  final WithdrawalRequestFormManager withdrawalRequestFormManager;
  final WithdrawalRequestDataManager withdrawalRequestDataManager;
  final IWithdrawalRequestDataBuilder withdrawalRequestDataBuilder;

  /// Entrypoint 1: Form-Based Deletion (Uses active form manager cubit instances)
  Future<void> deleteWithdrawalRequestFromForm({
    required String withdrawalRequestId,
  }) async {
    await deleteWithdrawalRequest(
      withdrawalRequestId: withdrawalRequestId,
    );
  }

  /// Entrypoint 2: Direct List-Item Deletion (Passes entity down directly from UI row item context)
  Future<void> deleteWithdrawalRequestByEntity({
    required WithdrawalRequestEntity withdrawalRequestEntity,
  }) async {
    await deleteWithdrawalRequest(
      withdrawalRequestId: withdrawalRequestEntity.id,
    );
  }

  /// 🔐 Core Private Worker Method (Handles actual deletion sequencing)
  Future<void> deleteWithdrawalRequest({
    required String? withdrawalRequestId,
  }) async {
    final WithdrawalRequestDeleteData? deleteData =
        _buildWithdrawalRequestDeleteData(
      withdrawalRequestId: withdrawalRequestId,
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
        // 1. Erase WithdrawalRequest document data
        withdrawalRequestDataManager.deleteWithdrawalRequestInfo(
          withdrawalRequestDeleteData: deleteData,
        ),
      ]);

      emit(state.copyWith(formStatus: SubmissionSuccess()));
    } catch (e) {
      debugPrint(
          'WithdrawalRequestDeleteCubit | deleteWithdrawalRequest | error: $e');
      emit(state.copyWith(
          formStatus: const SubmissionFailed('Deletion failed.')));
    }
  }

  WithdrawalRequestDeleteData? _buildWithdrawalRequestDeleteData({
    required String? withdrawalRequestId,
  }) {
    return withdrawalRequestDataBuilder.buildDeleteData(
      withdrawalRequestId: withdrawalRequestId,
    );
  }
}
