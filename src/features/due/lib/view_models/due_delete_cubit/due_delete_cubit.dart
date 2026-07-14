import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:due/due.dart';
import 'package:due/applications/data/models/due_delete_data.dart';
import 'package:due/applications/managers/due_data_manager.dart';
import 'package:due/applications/data/builders/i_builder/i_due_data_builder.dart';
import 'package:due/applications/managers/due_form_manager.dart';
import 'package:due/domain/entities/due_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:submission_state/submission_state.dart';
import 'package:flutter/foundation.dart';

import 'package:due/applications/managers/due_image_state_manager.dart';

part 'due_delete_state.dart';

class DueDeleteCubit extends Cubit<DueDeleteState> {
  DueDeleteCubit({
    required this.dueFormManager,
    required this.dueDataBuilder,
    required this.dueDataManager,
    required this.dueImageStateManager,
    required this.shopSelectionCubit,
    required this.customerSelectionCubit,
  }) : super(const DueDeleteState());

  final DueFormManager dueFormManager;
  final DueDataManager dueDataManager;
  final IDueDataBuilder dueDataBuilder;

  final DueImageStateManager dueImageStateManager;

  final ShopSelectionCubit shopSelectionCubit;

  final CustomerSelectionCubit customerSelectionCubit;

  ImageFieldCubit get imgUrlFieldCubit => dueFormManager.imgUrlCubit;

  /// Entrypoint 1: Form-Based Deletion (Uses active form manager cubit instances)
  Future<void> deleteDueFromForm({
    required String dueId,
  }) async {
    await deleteDue(
      dueId: dueId,
      imgUrl: imgUrlFieldCubit.state.imageUrl,
      imgUrlCubit: imgUrlFieldCubit,
    );
  }

  /// Entrypoint 2: Direct List-Item Deletion (Passes entity down directly from UI row item context)
  Future<void> deleteDueByEntity({
    required DueEntity dueEntity,
  }) async {
    await deleteDue(
      dueId: dueEntity.id,
      imgUrl: dueEntity.imgUrl,
    );
  }

  /// 🔐 Core Private Worker Method (Handles actual deletion sequencing)
  Future<void> deleteDue({
    required String? dueId,
    String? imgUrl,
    ImageFieldCubit? imgUrlCubit,
  }) async {
    final DueDeleteData? deleteData = _buildDueDeleteData(
      dueId: dueId,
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
        // 1. Erase Due document data
        dueDataManager.deleteDueInfo(
          dueDeleteData: deleteData,
        ),

        // 2. Clean up Due Images

        dueImageStateManager.deleteImage(
          imgUrl: imgUrl,
          cubit: imgUrlCubit,
        ),
      ]);

      emit(state.copyWith(formStatus: SubmissionSuccess()));
    } catch (e) {
      debugPrint('DueDeleteCubit | deleteDue | error: $e');
      emit(state.copyWith(
          formStatus: const SubmissionFailed('Deletion failed.')));
    }
  }

  DueDeleteData? _buildDueDeleteData({
    required String? dueId,
  }) {
    final String? shopId = shopSelectionCubit.selectedShop?.id;
    final String? customerId = customerSelectionCubit.selectedCustomer?.id;

    return dueDataBuilder.buildDeleteData(
      dueId: dueId,
      shopId: shopId,
      customerId: customerId,
    );
  }
}
