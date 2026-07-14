import 'package:user/data/enums/gender.dart';

import 'package:customer/data/enums/customer_type.dart';

import 'package:flutter/material.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:navigation_without_context/navigation_without_context.dart';
import 'package:customer/applications/data/builders/i_builder/i_customer_data_builder.dart';
import 'package:customer/applications/data/models/customer_form_data.dart';
import 'package:customer/applications/managers/customer_data_manager.dart';
import 'package:customer/applications/managers/customer_form_manager.dart';

import 'package:data_parser/data_parser.dart';

import 'package:customer/applications/managers/customer_image_state_manager.dart';

import 'package:reusable_editor/reusable_editor.dart';
import 'package:submission_state/submission_state.dart';
import 'package:customer/customer.dart';

part 'edit_customer_state.dart';

class EditCustomerCubit extends Cubit<EditCustomerState> {
  EditCustomerCubit({
    required this.customerFormManager,
    required this.customerDataManager,
    required this.customerDataBuilder,
    required this.customerImageStateManager,
    required this.shopSelectionCubit,
  }) : super(const EditCustomerState());

  // ------- Field declarations -------
  final CustomerFormManager customerFormManager;
  final CustomerDataManager customerDataManager;
  final ICustomerDataBuilder customerDataBuilder;

  final CustomerImageStateManager customerImageStateManager;

  final ShopSelectionCubit shopSelectionCubit;

  ImageFieldCubit get imgUrlFieldCubit => customerFormManager.imgUrlCubit;

  TextFieldCubit get nameFieldCubit => customerFormManager.nameCubit;

  TextFieldCubit get totalDueFieldCubit => customerFormManager.totalDueCubit;

  TextFieldCubit get emailFieldCubit => customerFormManager.emailCubit;

  TextFieldCubit get phoneNumberFieldCubit =>
      customerFormManager.phoneNumberCubit;

  TextFieldCubit get totalPaidFieldCubit => customerFormManager.totalPaidCubit;

  TextFieldCubit get totalPurchasesFieldCubit =>
      customerFormManager.totalPurchasesCubit;

  TextFieldCubit get permittedDueAmountFieldCubit =>
      customerFormManager.permittedDueAmountCubit;

  TextFieldCubit get loyaltyPointsFieldCubit =>
      customerFormManager.loyaltyPointsCubit;

  DateTimeCubit get dateOfBirthFieldCubit =>
      customerFormManager.dateOfBirthCubit;

  DateTimeCubit get lastPurchaseDateFieldCubit =>
      customerFormManager.lastPurchaseDateCubit;

  EnumOptionCubit<Gender> get genderNameFieldCubit =>
      customerFormManager.genderManager.nameCubit;

  EnumOptionCubit<CustomerType> get customerTypeNameFieldCubit =>
      customerFormManager.customerTypeManager.nameCubit;

  TextFieldCubit get notesFieldCubit => customerFormManager.notesCubit;

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  void clear() {
    customerFormManager.clear();
    emit(const EditCustomerState());
  }

  void initialize(CustomerEntity? customer) {
    final bool isUpdate = customer?.id != null;
    final String? shopId = shopSelectionCubit.selectedShop?.id;

    emit(
      state.copyWith(
        isUpdate: isUpdate,
        customerId: customer?.id,
        shopId: shopId,
      ),
    );

    if (!isUpdate || customer == null) return;

    nameFieldCubit.onChanged(customer.name);

    totalDueFieldCubit.onChanged(customer.totalDue?.toFormattedString());

    emailFieldCubit.onChanged(customer.email);

    phoneNumberFieldCubit.onChanged(customer.phoneNumber);

    totalPaidFieldCubit.onChanged(customer.totalPaid?.toFormattedString());

    totalPurchasesFieldCubit
        .onChanged(customer.totalPurchases?.toFormattedString());

    permittedDueAmountFieldCubit
        .onChanged(customer.permittedDueAmount?.toFormattedString());

    loyaltyPointsFieldCubit.onChanged(customer.loyaltyPoints.toString());

    notesFieldCubit.onChanged(customer.notes);
  }

  // -------- Submit Customer Edit Form -------------
  void submitCustomerForm({String? customerId}) {
    final isValidForm = (formKey.currentState?.validate() ?? false) &&
        customerFormManager.validate(isCreating: customerId == null);

    if (!isValidForm) {
      emit(state.copyWith(
          formStatus:
              const SubmissionFailed('Customer Form validation failed')));
      return;
    }

    submit(customerId: customerId);
  }

  // ----- Save / Update the Customer Entity -------
  Future<void> submit({String? customerId}) async {
    final CustomerFormData? customerFormData =
        _buildCustomerFormData(customerId: customerId);

    if (customerFormData == null) {
      emit(state.copyWith(
          formStatus: const SubmissionFailed('Invalid Customer Form Data')));
      return;
    }

    emit(state.copyWith(formStatus: FormSubmitting()));

    try {
      if (customerId == null) {
        customerId = await customerDataManager.saveCustomerInfo(
            customerFormData: customerFormData);
      } else {
        await customerDataManager.updateCustomerInfo(
            customerFormData: customerFormData);
      }

      await customerImageStateManager.uploadImage(
        customerId: customerId,
        shopId: state.shopId,
        pickedFile: customerFormManager.imgUrlPickedFile,
        cubit: imgUrlFieldCubit,
      );

      emit(state.copyWith(formStatus: SubmissionSuccess()));

      //// back from the form screen
      // navigator.goBack();
    } catch (e) {
      emit(state.copyWith(formStatus: SubmissionFailed(e.toString())));
    }
  }

  CustomerFormData? _buildCustomerFormData({String? customerId}) {
    final CustomerEntity? customerEntity =
        customerFormManager.getCustomerEntity(
      customerId: customerId ?? state.customerId,
    );

    return customerDataBuilder.buildFormData(
      customerEntity: customerEntity,
      shopId: state.shopId,
    );
  }
}
