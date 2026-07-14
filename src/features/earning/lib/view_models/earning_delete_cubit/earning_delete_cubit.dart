import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:earning/earning.dart';
import 'package:earning/applications/data/models/earning_delete_data.dart';
import 'package:earning/applications/managers/earning_data_manager.dart';
import 'package:earning/applications/data/builders/i_builder/i_earning_data_builder.dart';
import 'package:earning/applications/managers/earning_form_manager.dart';
import 'package:earning/domain/entities/earning_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:submission_state/submission_state.dart';
import 'package:flutter/foundation.dart';

part 'earning_delete_state.dart';

class EarningDeleteCubit extends Cubit<EarningDeleteState> {
  EarningDeleteCubit({
    required this.earningFormManager,
    required this.earningDataBuilder,
    required this.earningDataManager,
    required this.riderSelectionCubit,
  }) : super(const EarningDeleteState());

  final EarningFormManager earningFormManager;
  final EarningDataManager earningDataManager;
  final IEarningDataBuilder earningDataBuilder;

  final RiderSelectionCubit riderSelectionCubit;

  /// Entrypoint 1: Form-Based Deletion (Uses active form manager cubit instances)
  Future<void> deleteEarningFromForm({
    required String earningId,
  }) async {
    await deleteEarning(
      earningId: earningId,
    );
  }

  /// Entrypoint 2: Direct List-Item Deletion (Passes entity down directly from UI row item context)
  Future<void> deleteEarningByEntity({
    required EarningEntity earningEntity,
  }) async {
    await deleteEarning(
      earningId: earningEntity.id,
    );
  }

  /// 🔐 Core Private Worker Method (Handles actual deletion sequencing)
  Future<void> deleteEarning({
    required String? earningId,
  }) async {
    final EarningDeleteData? deleteData = _buildEarningDeleteData(
      earningId: earningId,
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
        // 1. Erase Earning document data
        earningDataManager.deleteEarningInfo(
          earningDeleteData: deleteData,
        ),
      ]);

      emit(state.copyWith(formStatus: SubmissionSuccess()));
    } catch (e) {
      debugPrint('EarningDeleteCubit | deleteEarning | error: $e');
      emit(state.copyWith(
          formStatus: const SubmissionFailed('Deletion failed.')));
    }
  }

  EarningDeleteData? _buildEarningDeleteData({
    required String? earningId,
  }) {
    final String? riderId = riderSelectionCubit.selectedRider?.id;

    return earningDataBuilder.buildDeleteData(
      earningId: earningId,
      riderId: riderId,
    );
  }
}
