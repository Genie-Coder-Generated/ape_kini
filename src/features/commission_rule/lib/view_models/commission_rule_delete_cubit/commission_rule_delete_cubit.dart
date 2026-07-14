import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:commission_rule/commission_rule.dart';
import 'package:commission_rule/applications/data/models/commission_rule_delete_data.dart';
import 'package:commission_rule/applications/managers/commission_rule_data_manager.dart';
import 'package:commission_rule/applications/data/builders/i_builder/i_commission_rule_data_builder.dart';
import 'package:commission_rule/applications/managers/commission_rule_form_manager.dart';
import 'package:commission_rule/domain/entities/commission_rule_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:submission_state/submission_state.dart';
import 'package:flutter/foundation.dart';

part 'commission_rule_delete_state.dart';

class CommissionRuleDeleteCubit extends Cubit<CommissionRuleDeleteState> {
  CommissionRuleDeleteCubit({
    required this.commissionRuleFormManager,
    required this.commissionRuleDataBuilder,
    required this.commissionRuleDataManager,
  }) : super(const CommissionRuleDeleteState());

  final CommissionRuleFormManager commissionRuleFormManager;
  final CommissionRuleDataManager commissionRuleDataManager;
  final ICommissionRuleDataBuilder commissionRuleDataBuilder;

  /// Entrypoint 1: Form-Based Deletion (Uses active form manager cubit instances)
  Future<void> deleteCommissionRuleFromForm({
    required String commissionRuleId,
  }) async {
    await deleteCommissionRule(
      commissionRuleId: commissionRuleId,
    );
  }

  /// Entrypoint 2: Direct List-Item Deletion (Passes entity down directly from UI row item context)
  Future<void> deleteCommissionRuleByEntity({
    required CommissionRuleEntity commissionRuleEntity,
  }) async {
    await deleteCommissionRule(
      commissionRuleId: commissionRuleEntity.id,
    );
  }

  /// 🔐 Core Private Worker Method (Handles actual deletion sequencing)
  Future<void> deleteCommissionRule({
    required String? commissionRuleId,
  }) async {
    final CommissionRuleDeleteData? deleteData = _buildCommissionRuleDeleteData(
      commissionRuleId: commissionRuleId,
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
        // 1. Erase CommissionRule document data
        commissionRuleDataManager.deleteCommissionRuleInfo(
          commissionRuleDeleteData: deleteData,
        ),
      ]);

      emit(state.copyWith(formStatus: SubmissionSuccess()));
    } catch (e) {
      debugPrint(
          'CommissionRuleDeleteCubit | deleteCommissionRule | error: $e');
      emit(state.copyWith(
          formStatus: const SubmissionFailed('Deletion failed.')));
    }
  }

  CommissionRuleDeleteData? _buildCommissionRuleDeleteData({
    required String? commissionRuleId,
  }) {
    return commissionRuleDataBuilder.buildDeleteData(
      commissionRuleId: commissionRuleId,
    );
  }
}
