import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:customer/customer.dart';
import 'package:customer/applications/data/models/customer_delete_data.dart';
import 'package:customer/applications/managers/customer_data_manager.dart';
import 'package:customer/applications/data/builders/i_builder/i_customer_data_builder.dart';
import 'package:customer/applications/managers/customer_form_manager.dart';
import 'package:customer/domain/entities/customer_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:submission_state/submission_state.dart';
import 'package:flutter/foundation.dart';

import 'package:customer/applications/managers/customer_image_state_manager.dart';

part 'customer_delete_state.dart';

class CustomerDeleteCubit extends Cubit<CustomerDeleteState> {
  CustomerDeleteCubit({
    required this.customerFormManager,
    required this.customerDataBuilder,
    required this.customerDataManager,
    required this.customerImageStateManager,
    required this.shopSelectionCubit,
  }) : super(const CustomerDeleteState());

  final CustomerFormManager customerFormManager;
  final CustomerDataManager customerDataManager;
  final ICustomerDataBuilder customerDataBuilder;

  final CustomerImageStateManager customerImageStateManager;

  final ShopSelectionCubit shopSelectionCubit;

  ImageFieldCubit get imgUrlFieldCubit => customerFormManager.imgUrlCubit;

  /// Entrypoint 1: Form-Based Deletion (Uses active form manager cubit instances)
  Future<void> deleteCustomerFromForm({
    required String customerId,
  }) async {
    await deleteCustomer(
      customerId: customerId,
      imgUrl: imgUrlFieldCubit.state.imageUrl,
      imgUrlCubit: imgUrlFieldCubit,
    );
  }

  /// Entrypoint 2: Direct List-Item Deletion (Passes entity down directly from UI row item context)
  Future<void> deleteCustomerByEntity({
    required CustomerEntity customerEntity,
  }) async {
    await deleteCustomer(
      customerId: customerEntity.id,
      imgUrl: customerEntity.imgUrl,
    );
  }

  /// 🔐 Core Private Worker Method (Handles actual deletion sequencing)
  Future<void> deleteCustomer({
    required String? customerId,
    String? imgUrl,
    ImageFieldCubit? imgUrlCubit,
  }) async {
    final CustomerDeleteData? deleteData = _buildCustomerDeleteData(
      customerId: customerId,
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
        // 1. Erase Customer document data
        customerDataManager.deleteCustomerInfo(
          customerDeleteData: deleteData,
        ),

        // 2. Clean up Customer Images

        customerImageStateManager.deleteImage(
          imgUrl: imgUrl,
          cubit: imgUrlCubit,
        ),
      ]);

      emit(state.copyWith(formStatus: SubmissionSuccess()));
    } catch (e) {
      debugPrint('CustomerDeleteCubit | deleteCustomer | error: $e');
      emit(state.copyWith(
          formStatus: const SubmissionFailed('Deletion failed.')));
    }
  }

  CustomerDeleteData? _buildCustomerDeleteData({
    required String? customerId,
  }) {
    final String? shopId = shopSelectionCubit.selectedShop?.id;

    return customerDataBuilder.buildDeleteData(
      customerId: customerId,
      shopId: shopId,
    );
  }
}
