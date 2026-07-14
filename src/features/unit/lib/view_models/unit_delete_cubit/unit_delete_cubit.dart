import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:unit/unit.dart';
import 'package:unit/applications/data/models/unit_delete_data.dart';
import 'package:unit/applications/managers/unit_data_manager.dart';
import 'package:unit/applications/data/builders/i_builder/i_unit_data_builder.dart';
import 'package:unit/applications/managers/unit_form_manager.dart';
import 'package:unit/domain/entities/unit_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:submission_state/submission_state.dart';
import 'package:flutter/foundation.dart';

part 'unit_delete_state.dart';

class UnitDeleteCubit extends Cubit<UnitDeleteState> {
  UnitDeleteCubit({
    required this.unitFormManager,
    required this.unitDataBuilder,
    required this.unitDataManager,
    required this.measurementSelectionCubit,
  }) : super(const UnitDeleteState());

  final UnitFormManager unitFormManager;
  final UnitDataManager unitDataManager;
  final IUnitDataBuilder unitDataBuilder;

  final MeasurementSelectionCubit measurementSelectionCubit;

  /// Entrypoint 1: Form-Based Deletion (Uses active form manager cubit instances)
  Future<void> deleteUnitFromForm({
    required String unitId,
  }) async {
    await deleteUnit(
      unitId: unitId,
    );
  }

  /// Entrypoint 2: Direct List-Item Deletion (Passes entity down directly from UI row item context)
  Future<void> deleteUnitByEntity({
    required UnitEntity unitEntity,
  }) async {
    await deleteUnit(
      unitId: unitEntity.unitId,
    );
  }

  /// 🔐 Core Private Worker Method (Handles actual deletion sequencing)
  Future<void> deleteUnit({
    required String? unitId,
  }) async {
    final UnitDeleteData? deleteData = _buildUnitDeleteData(
      unitId: unitId,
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
        // 1. Erase Unit document data
        unitDataManager.deleteUnitInfo(
          unitDeleteData: deleteData,
        ),
      ]);

      emit(state.copyWith(formStatus: SubmissionSuccess()));
    } catch (e) {
      debugPrint('UnitDeleteCubit | deleteUnit | error: $e');
      emit(state.copyWith(
          formStatus: const SubmissionFailed('Deletion failed.')));
    }
  }

  UnitDeleteData? _buildUnitDeleteData({
    required String? unitId,
  }) {
    final String? measurementId =
        measurementSelectionCubit.selectedMeasurement?.id;

    return unitDataBuilder.buildDeleteData(
      unitId: unitId,
      measurementId: measurementId,
    );
  }
}
