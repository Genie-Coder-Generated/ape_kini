import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rider/rider.dart';
import 'package:rider/applications/data/models/rider_delete_data.dart';
import 'package:rider/applications/managers/rider_data_manager.dart';
import 'package:rider/applications/data/builders/i_builder/i_rider_data_builder.dart';
import 'package:rider/applications/managers/rider_form_manager.dart';
import 'package:rider/domain/entities/rider_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:submission_state/submission_state.dart';
import 'package:flutter/foundation.dart';

import 'package:rider/applications/managers/rider_image_state_manager.dart';

part 'rider_delete_state.dart';

class RiderDeleteCubit extends Cubit<RiderDeleteState> {
  RiderDeleteCubit({
    required this.riderFormManager,
    required this.riderDataBuilder,
    required this.riderDataManager,
    required this.riderImageStateManager,
  }) : super(const RiderDeleteState());

  final RiderFormManager riderFormManager;
  final RiderDataManager riderDataManager;
  final IRiderDataBuilder riderDataBuilder;

  final RiderImageStateManager riderImageStateManager;

  ImageFieldCubit get imgUrlFieldCubit => riderFormManager.imgUrlCubit;

  /// Entrypoint 1: Form-Based Deletion (Uses active form manager cubit instances)
  Future<void> deleteRiderFromForm({
    required String riderId,
  }) async {
    await deleteRider(
      riderId: riderId,
      imgUrl: imgUrlFieldCubit.state.imageUrl,
      imgUrlCubit: imgUrlFieldCubit,
    );
  }

  /// Entrypoint 2: Direct List-Item Deletion (Passes entity down directly from UI row item context)
  Future<void> deleteRiderByEntity({
    required RiderEntity riderEntity,
  }) async {
    await deleteRider(
      riderId: riderEntity.id,
      imgUrl: riderEntity.imgUrl,
    );
  }

  /// 🔐 Core Private Worker Method (Handles actual deletion sequencing)
  Future<void> deleteRider({
    required String? riderId,
    String? imgUrl,
    ImageFieldCubit? imgUrlCubit,
  }) async {
    final RiderDeleteData? deleteData = _buildRiderDeleteData(
      riderId: riderId,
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
        // 1. Erase Rider document data
        riderDataManager.deleteRiderInfo(
          riderDeleteData: deleteData,
        ),

        // 2. Clean up Rider Images

        riderImageStateManager.deleteImage(
          imgUrl: imgUrl,
          cubit: imgUrlCubit,
        ),
      ]);

      emit(state.copyWith(formStatus: SubmissionSuccess()));
    } catch (e) {
      debugPrint('RiderDeleteCubit | deleteRider | error: $e');
      emit(state.copyWith(
          formStatus: const SubmissionFailed('Deletion failed.')));
    }
  }

  RiderDeleteData? _buildRiderDeleteData({
    required String? riderId,
  }) {
    return riderDataBuilder.buildDeleteData(
      riderId: riderId,
    );
  }
}
