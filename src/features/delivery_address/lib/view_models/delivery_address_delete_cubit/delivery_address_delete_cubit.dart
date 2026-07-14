import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:delivery_address/delivery_address.dart';
import 'package:delivery_address/applications/data/models/delivery_address_delete_data.dart';
import 'package:delivery_address/applications/managers/delivery_address_data_manager.dart';
import 'package:delivery_address/applications/data/builders/i_builder/i_delivery_address_data_builder.dart';
import 'package:delivery_address/applications/managers/delivery_address_form_manager.dart';
import 'package:delivery_address/domain/entities/delivery_address_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:submission_state/submission_state.dart';
import 'package:flutter/foundation.dart';

part 'delivery_address_delete_state.dart';

class DeliveryAddressDeleteCubit extends Cubit<DeliveryAddressDeleteState> {
  DeliveryAddressDeleteCubit({
    required this.deliveryAddressFormManager,
    required this.deliveryAddressDataBuilder,
    required this.deliveryAddressDataManager,
  }) : super(const DeliveryAddressDeleteState());

  final DeliveryAddressFormManager deliveryAddressFormManager;
  final DeliveryAddressDataManager deliveryAddressDataManager;
  final IDeliveryAddressDataBuilder deliveryAddressDataBuilder;

  /// Entrypoint 1: Form-Based Deletion (Uses active form manager cubit instances)
  Future<void> deleteDeliveryAddressFromForm({
    required String deliveryAddressId,
  }) async {
    await deleteDeliveryAddress(
      deliveryAddressId: deliveryAddressId,
    );
  }

  /// Entrypoint 2: Direct List-Item Deletion (Passes entity down directly from UI row item context)
  Future<void> deleteDeliveryAddressByEntity({
    required DeliveryAddressEntity deliveryAddressEntity,
  }) async {
    await deleteDeliveryAddress(
      deliveryAddressId: deliveryAddressEntity.id,
    );
  }

  /// 🔐 Core Private Worker Method (Handles actual deletion sequencing)
  Future<void> deleteDeliveryAddress({
    required String? deliveryAddressId,
  }) async {
    final DeliveryAddressDeleteData? deleteData =
        _buildDeliveryAddressDeleteData(
      deliveryAddressId: deliveryAddressId,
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
        // 1. Erase DeliveryAddress document data
        deliveryAddressDataManager.deleteDeliveryAddressInfo(
          deliveryAddressDeleteData: deleteData,
        ),
      ]);

      emit(state.copyWith(formStatus: SubmissionSuccess()));
    } catch (e) {
      debugPrint(
          'DeliveryAddressDeleteCubit | deleteDeliveryAddress | error: $e');
      emit(state.copyWith(
          formStatus: const SubmissionFailed('Deletion failed.')));
    }
  }

  DeliveryAddressDeleteData? _buildDeliveryAddressDeleteData({
    required String? deliveryAddressId,
  }) {
    return deliveryAddressDataBuilder.buildDeleteData(
      deliveryAddressId: deliveryAddressId,
    );
  }
}
