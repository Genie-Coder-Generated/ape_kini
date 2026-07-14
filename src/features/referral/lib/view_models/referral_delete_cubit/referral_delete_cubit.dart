import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:referral/referral.dart';
import 'package:referral/applications/data/models/referral_delete_data.dart';
import 'package:referral/applications/managers/referral_data_manager.dart';
import 'package:referral/applications/data/builders/i_builder/i_referral_data_builder.dart';
import 'package:referral/applications/managers/referral_form_manager.dart';
import 'package:referral/domain/entities/referral_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:submission_state/submission_state.dart';
import 'package:flutter/foundation.dart';

part 'referral_delete_state.dart';

class ReferralDeleteCubit extends Cubit<ReferralDeleteState> {
  ReferralDeleteCubit({
    required this.referralFormManager,
    required this.referralDataBuilder,
    required this.referralDataManager,
  }) : super(const ReferralDeleteState());

  final ReferralFormManager referralFormManager;
  final ReferralDataManager referralDataManager;
  final IReferralDataBuilder referralDataBuilder;

  /// Entrypoint 1: Form-Based Deletion (Uses active form manager cubit instances)
  Future<void> deleteReferralFromForm({
    required String referralId,
  }) async {
    await deleteReferral(
      referralId: referralId,
    );
  }

  /// Entrypoint 2: Direct List-Item Deletion (Passes entity down directly from UI row item context)
  Future<void> deleteReferralByEntity({
    required ReferralEntity referralEntity,
  }) async {
    await deleteReferral(
      referralId: referralEntity.id,
    );
  }

  /// 🔐 Core Private Worker Method (Handles actual deletion sequencing)
  Future<void> deleteReferral({
    required String? referralId,
  }) async {
    final ReferralDeleteData? deleteData = _buildReferralDeleteData(
      referralId: referralId,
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
        // 1. Erase Referral document data
        referralDataManager.deleteReferralInfo(
          referralDeleteData: deleteData,
        ),
      ]);

      emit(state.copyWith(formStatus: SubmissionSuccess()));
    } catch (e) {
      debugPrint('ReferralDeleteCubit | deleteReferral | error: $e');
      emit(state.copyWith(
          formStatus: const SubmissionFailed('Deletion failed.')));
    }
  }

  ReferralDeleteData? _buildReferralDeleteData({
    required String? referralId,
  }) {
    return referralDataBuilder.buildDeleteData(
      referralId: referralId,
    );
  }
}
