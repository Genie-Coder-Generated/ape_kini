import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:subscription/subscription.dart';
import 'package:subscription/applications/data/models/subscription_delete_data.dart';
import 'package:subscription/applications/managers/subscription_data_manager.dart';
import 'package:subscription/applications/data/builders/i_builder/i_subscription_data_builder.dart';
import 'package:subscription/applications/managers/subscription_form_manager.dart';
import 'package:subscription/domain/entities/subscription_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:submission_state/submission_state.dart';
import 'package:flutter/foundation.dart';

part 'subscription_delete_state.dart';

class SubscriptionDeleteCubit extends Cubit<SubscriptionDeleteState> {
  SubscriptionDeleteCubit({
    required this.subscriptionFormManager,
    required this.subscriptionDataBuilder,
    required this.subscriptionDataManager,
    required this.shopSelectionCubit,
  }) : super(const SubscriptionDeleteState());

  final SubscriptionFormManager subscriptionFormManager;
  final SubscriptionDataManager subscriptionDataManager;
  final ISubscriptionDataBuilder subscriptionDataBuilder;

  final ShopSelectionCubit shopSelectionCubit;

  /// Entrypoint 1: Form-Based Deletion (Uses active form manager cubit instances)
  Future<void> deleteSubscriptionFromForm({
    required String subscriptionId,
  }) async {
    await deleteSubscription(
      subscriptionId: subscriptionId,
    );
  }

  /// Entrypoint 2: Direct List-Item Deletion (Passes entity down directly from UI row item context)
  Future<void> deleteSubscriptionByEntity({
    required SubscriptionEntity subscriptionEntity,
  }) async {
    await deleteSubscription(
      subscriptionId: subscriptionEntity.id,
    );
  }

  /// 🔐 Core Private Worker Method (Handles actual deletion sequencing)
  Future<void> deleteSubscription({
    required String? subscriptionId,
  }) async {
    final SubscriptionDeleteData? deleteData = _buildSubscriptionDeleteData(
      subscriptionId: subscriptionId,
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
        // 1. Erase Subscription document data
        subscriptionDataManager.deleteSubscriptionInfo(
          subscriptionDeleteData: deleteData,
        ),
      ]);

      emit(state.copyWith(formStatus: SubmissionSuccess()));
    } catch (e) {
      debugPrint('SubscriptionDeleteCubit | deleteSubscription | error: $e');
      emit(state.copyWith(
          formStatus: const SubmissionFailed('Deletion failed.')));
    }
  }

  SubscriptionDeleteData? _buildSubscriptionDeleteData({
    required String? subscriptionId,
  }) {
    final String? shopId = shopSelectionCubit.selectedShop?.id;

    return subscriptionDataBuilder.buildDeleteData(
      subscriptionId: subscriptionId,
      shopId: shopId,
    );
  }
}
