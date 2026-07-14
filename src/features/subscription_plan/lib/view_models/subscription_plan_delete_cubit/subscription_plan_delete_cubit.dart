import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:subscription_plan/subscription_plan.dart';
import 'package:subscription_plan/applications/data/models/subscription_plan_delete_data.dart';
import 'package:subscription_plan/applications/managers/subscription_plan_data_manager.dart';
import 'package:subscription_plan/applications/data/builders/i_builder/i_subscription_plan_data_builder.dart';
import 'package:subscription_plan/applications/managers/subscription_plan_form_manager.dart';
import 'package:subscription_plan/domain/entities/subscription_plan_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:submission_state/submission_state.dart';
import 'package:flutter/foundation.dart';

part 'subscription_plan_delete_state.dart';

class SubscriptionPlanDeleteCubit extends Cubit<SubscriptionPlanDeleteState> {
  SubscriptionPlanDeleteCubit({
    required this.subscriptionPlanFormManager,
    required this.subscriptionPlanDataBuilder,
    required this.subscriptionPlanDataManager,
  }) : super(const SubscriptionPlanDeleteState());

  final SubscriptionPlanFormManager subscriptionPlanFormManager;
  final SubscriptionPlanDataManager subscriptionPlanDataManager;
  final ISubscriptionPlanDataBuilder subscriptionPlanDataBuilder;

  /// Entrypoint 1: Form-Based Deletion (Uses active form manager cubit instances)
  Future<void> deleteSubscriptionPlanFromForm({
    required String subscriptionPlanId,
  }) async {
    await deleteSubscriptionPlan(
      subscriptionPlanId: subscriptionPlanId,
    );
  }

  /// Entrypoint 2: Direct List-Item Deletion (Passes entity down directly from UI row item context)
  Future<void> deleteSubscriptionPlanByEntity({
    required SubscriptionPlanEntity subscriptionPlanEntity,
  }) async {
    await deleteSubscriptionPlan(
      subscriptionPlanId: subscriptionPlanEntity.id,
    );
  }

  /// 🔐 Core Private Worker Method (Handles actual deletion sequencing)
  Future<void> deleteSubscriptionPlan({
    required String? subscriptionPlanId,
  }) async {
    final SubscriptionPlanDeleteData? deleteData =
        _buildSubscriptionPlanDeleteData(
      subscriptionPlanId: subscriptionPlanId,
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
        // 1. Erase SubscriptionPlan document data
        subscriptionPlanDataManager.deleteSubscriptionPlanInfo(
          subscriptionPlanDeleteData: deleteData,
        ),
      ]);

      emit(state.copyWith(formStatus: SubmissionSuccess()));
    } catch (e) {
      debugPrint(
          'SubscriptionPlanDeleteCubit | deleteSubscriptionPlan | error: $e');
      emit(state.copyWith(
          formStatus: const SubmissionFailed('Deletion failed.')));
    }
  }

  SubscriptionPlanDeleteData? _buildSubscriptionPlanDeleteData({
    required String? subscriptionPlanId,
  }) {
    return subscriptionPlanDataBuilder.buildDeleteData(
      subscriptionPlanId: subscriptionPlanId,
    );
  }
}
