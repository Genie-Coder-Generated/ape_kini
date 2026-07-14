import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:measurement/measurement.dart';
import 'package:measurement/applications/data/models/measurement_delete_data.dart';
import 'package:measurement/applications/managers/measurement_data_manager.dart';
import 'package:measurement/applications/data/builders/i_builder/i_measurement_data_builder.dart';
import 'package:measurement/applications/managers/measurement_form_manager.dart';
import 'package:measurement/domain/entities/measurement_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:submission_state/submission_state.dart';
import 'package:flutter/foundation.dart';

part 'measurement_delete_state.dart';

class MeasurementDeleteCubit extends Cubit<MeasurementDeleteState> {
  MeasurementDeleteCubit({
    required this.measurementFormManager,
    required this.measurementDataBuilder,
    required this.measurementDataManager,
  }) : super(const MeasurementDeleteState());

  final MeasurementFormManager measurementFormManager;
  final MeasurementDataManager measurementDataManager;
  final IMeasurementDataBuilder measurementDataBuilder;

  /// Entrypoint 1: Form-Based Deletion (Uses active form manager cubit instances)
  Future<void> deleteMeasurementFromForm({
    required String measurementId,
  }) async {
    await deleteMeasurement(
      measurementId: measurementId,
    );
  }

  /// Entrypoint 2: Direct List-Item Deletion (Passes entity down directly from UI row item context)
  Future<void> deleteMeasurementByEntity({
    required MeasurementEntity measurementEntity,
  }) async {
    await deleteMeasurement(
      measurementId: measurementEntity.id,
    );
  }

  /// 🔐 Core Private Worker Method (Handles actual deletion sequencing)
  Future<void> deleteMeasurement({
    required String? measurementId,
  }) async {
    final MeasurementDeleteData? deleteData = _buildMeasurementDeleteData(
      measurementId: measurementId,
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
        // 1. Erase Measurement document data
        measurementDataManager.deleteMeasurementInfo(
          measurementDeleteData: deleteData,
        ),
      ]);

      emit(state.copyWith(formStatus: SubmissionSuccess()));
    } catch (e) {
      debugPrint('MeasurementDeleteCubit | deleteMeasurement | error: $e');
      emit(state.copyWith(
          formStatus: const SubmissionFailed('Deletion failed.')));
    }
  }

  MeasurementDeleteData? _buildMeasurementDeleteData({
    required String? measurementId,
  }) {
    return measurementDataBuilder.buildDeleteData(
      measurementId: measurementId,
    );
  }
}
