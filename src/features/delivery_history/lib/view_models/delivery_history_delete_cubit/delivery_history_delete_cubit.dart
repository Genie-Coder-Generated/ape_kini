import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:delivery_history/delivery_history.dart';
import 'package:delivery_history/applications/data/models/delivery_history_delete_data.dart';
import 'package:delivery_history/applications/managers/delivery_history_data_manager.dart';
import 'package:delivery_history/applications/data/builders/i_builder/i_delivery_history_data_builder.dart';
import 'package:delivery_history/applications/managers/delivery_history_form_manager.dart';
import 'package:delivery_history/domain/entities/delivery_history_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:submission_state/submission_state.dart';
import 'package:flutter/foundation.dart';

part 'delivery_history_delete_state.dart';

class DeliveryHistoryDeleteCubit extends Cubit<DeliveryHistoryDeleteState> {
  DeliveryHistoryDeleteCubit({
    required this.deliveryHistoryFormManager,
    required this.deliveryHistoryDataBuilder,
    required this.deliveryHistoryDataManager,
    required this.riderSelectionCubit,
  }) : super(const DeliveryHistoryDeleteState());

  final DeliveryHistoryFormManager deliveryHistoryFormManager;
  final DeliveryHistoryDataManager deliveryHistoryDataManager;
  final IDeliveryHistoryDataBuilder deliveryHistoryDataBuilder;

  final RiderSelectionCubit riderSelectionCubit;

  /// Entrypoint 1: Form-Based Deletion (Uses active form manager cubit instances)
  Future<void> deleteDeliveryHistoryFromForm({
    required String deliveryHistoryId,
  }) async {
    await deleteDeliveryHistory(
      deliveryHistoryId: deliveryHistoryId,
    );
  }

  /// Entrypoint 2: Direct List-Item Deletion (Passes entity down directly from UI row item context)
  Future<void> deleteDeliveryHistoryByEntity({
    required DeliveryHistoryEntity deliveryHistoryEntity,
  }) async {
    await deleteDeliveryHistory(
      deliveryHistoryId: deliveryHistoryEntity.id,
    );
  }

  /// 🔐 Core Private Worker Method (Handles actual deletion sequencing)
  Future<void> deleteDeliveryHistory({
    required String? deliveryHistoryId,
  }) async {
    final DeliveryHistoryDeleteData? deleteData =
        _buildDeliveryHistoryDeleteData(
      deliveryHistoryId: deliveryHistoryId,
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
        // 1. Erase DeliveryHistory document data
        deliveryHistoryDataManager.deleteDeliveryHistoryInfo(
          deliveryHistoryDeleteData: deleteData,
        ),
      ]);

      emit(state.copyWith(formStatus: SubmissionSuccess()));
    } catch (e) {
      debugPrint(
          'DeliveryHistoryDeleteCubit | deleteDeliveryHistory | error: $e');
      emit(state.copyWith(
          formStatus: const SubmissionFailed('Deletion failed.')));
    }
  }

  DeliveryHistoryDeleteData? _buildDeliveryHistoryDeleteData({
    required String? deliveryHistoryId,
  }) {
    final String? riderId = riderSelectionCubit.selectedRider?.id;

    return deliveryHistoryDataBuilder.buildDeleteData(
      deliveryHistoryId: deliveryHistoryId,
      riderId: riderId,
    );
  }
}
