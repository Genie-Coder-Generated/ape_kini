import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:delivery/delivery.dart';
import 'package:delivery/applications/data/models/delivery_delete_data.dart';
import 'package:delivery/applications/managers/delivery_data_manager.dart';
import 'package:delivery/applications/data/builders/i_builder/i_delivery_data_builder.dart';
import 'package:delivery/applications/managers/delivery_form_manager.dart';
import 'package:delivery/domain/entities/delivery_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:submission_state/submission_state.dart';
import 'package:flutter/foundation.dart';

import 'package:delivery/applications/managers/delivery_image_state_manager.dart';

part 'delivery_delete_state.dart';

class DeliveryDeleteCubit extends Cubit<DeliveryDeleteState> {
  DeliveryDeleteCubit({
    required this.deliveryFormManager,
    required this.deliveryDataBuilder,
    required this.deliveryDataManager,
    required this.deliveryImageStateManager,
    required this.shopSelectionCubit,
    required this.branchSelectionCubit,
  }) : super(const DeliveryDeleteState());

  final DeliveryFormManager deliveryFormManager;
  final DeliveryDataManager deliveryDataManager;
  final IDeliveryDataBuilder deliveryDataBuilder;

  final DeliveryImageStateManager deliveryImageStateManager;

  final ShopSelectionCubit shopSelectionCubit;

  final BranchSelectionCubit branchSelectionCubit;

  ImageFieldCubit get proofOfDeliveryImgUrlFieldCubit =>
      deliveryFormManager.proofOfDeliveryImgUrlCubit;

  ImageFieldCubit get customerSignatureImgUrlFieldCubit =>
      deliveryFormManager.customerSignatureImgUrlCubit;

  /// Entrypoint 1: Form-Based Deletion (Uses active form manager cubit instances)
  Future<void> deleteDeliveryFromForm({
    required String deliveryId,
  }) async {
    await deleteDelivery(
      deliveryId: deliveryId,
      proofOfDeliveryImgUrl: proofOfDeliveryImgUrlFieldCubit.state.imageUrl,
      proofOfDeliveryImgUrlCubit: proofOfDeliveryImgUrlFieldCubit,
      customerSignatureImgUrl: customerSignatureImgUrlFieldCubit.state.imageUrl,
      customerSignatureImgUrlCubit: customerSignatureImgUrlFieldCubit,
    );
  }

  /// Entrypoint 2: Direct List-Item Deletion (Passes entity down directly from UI row item context)
  Future<void> deleteDeliveryByEntity({
    required DeliveryEntity deliveryEntity,
  }) async {
    await deleteDelivery(
      deliveryId: deliveryEntity.id,
      proofOfDeliveryImgUrl: deliveryEntity.proofOfDeliveryImgUrl,
      customerSignatureImgUrl: deliveryEntity.customerSignatureImgUrl,
    );
  }

  /// 🔐 Core Private Worker Method (Handles actual deletion sequencing)
  Future<void> deleteDelivery({
    required String? deliveryId,
    String? proofOfDeliveryImgUrl,
    ImageFieldCubit? proofOfDeliveryImgUrlCubit,
    String? customerSignatureImgUrl,
    ImageFieldCubit? customerSignatureImgUrlCubit,
  }) async {
    final DeliveryDeleteData? deleteData = _buildDeliveryDeleteData(
      deliveryId: deliveryId,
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
        // 1. Erase Delivery document data
        deliveryDataManager.deleteDeliveryInfo(
          deliveryDeleteData: deleteData,
        ),

        // 2. Clean up Delivery Images

        deliveryImageStateManager.deleteImage(
          imgUrl: proofOfDeliveryImgUrl,
          cubit: proofOfDeliveryImgUrlCubit,
        ),

        deliveryImageStateManager.deleteImage(
          imgUrl: customerSignatureImgUrl,
          cubit: customerSignatureImgUrlCubit,
        ),
      ]);

      emit(state.copyWith(formStatus: SubmissionSuccess()));
    } catch (e) {
      debugPrint('DeliveryDeleteCubit | deleteDelivery | error: $e');
      emit(state.copyWith(
          formStatus: const SubmissionFailed('Deletion failed.')));
    }
  }

  DeliveryDeleteData? _buildDeliveryDeleteData({
    required String? deliveryId,
  }) {
    final String? shopId = shopSelectionCubit.selectedShop?.id;
    final String? branchId = branchSelectionCubit.selectedBranch?.id;

    return deliveryDataBuilder.buildDeleteData(
      deliveryId: deliveryId,
      shopId: shopId,
      branchId: branchId,
    );
  }
}
