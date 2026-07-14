import 'package:branch/data/enums/branch_status.dart';

import 'package:flutter/material.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:navigation_without_context/navigation_without_context.dart';
import 'package:branch/applications/data/builders/i_builder/i_branch_data_builder.dart';
import 'package:branch/applications/data/models/branch_form_data.dart';
import 'package:branch/applications/managers/branch_data_manager.dart';
import 'package:branch/applications/managers/branch_form_manager.dart';

import 'package:reusable_editor/reusable_editor.dart';
import 'package:submission_state/submission_state.dart';
import 'package:branch/branch.dart';

part 'edit_branch_state.dart';

class EditBranchCubit extends Cubit<EditBranchState> {
  EditBranchCubit({
    required this.branchFormManager,
    required this.branchDataManager,
    required this.branchDataBuilder,
    required this.shopSelectionCubit,
  }) : super(const EditBranchState());

  // ------- Field declarations -------
  final BranchFormManager branchFormManager;
  final BranchDataManager branchDataManager;
  final IBranchDataBuilder branchDataBuilder;

  final ShopSelectionCubit shopSelectionCubit;

  TextFieldCubit get branchNameFieldCubit => branchFormManager.branchNameCubit;

  TextFieldCubit get branchCodeFieldCubit => branchFormManager.branchCodeCubit;

  TextFieldCubit get phoneFieldCubit => branchFormManager.phoneCubit;

  SwitchCubit get isMainBranchSwitchCubit =>
      branchFormManager.isMainBranchCubit;

  TextFieldCubit get addressStreetFieldCubit =>
      branchFormManager.addressManager.streetCubit;

  TextFieldCubit get addressCityFieldCubit =>
      branchFormManager.addressManager.cityCubit;

  TextFieldCubit get addressAreaFieldCubit =>
      branchFormManager.addressManager.areaCubit;

  TextFieldCubit get managerIdFieldCubit =>
      branchFormManager.managerManager.idCubit;

  TextFieldCubit get managerNameFieldCubit =>
      branchFormManager.managerManager.nameCubit;

  TextFieldCubit get managerImgUrlFieldCubit =>
      branchFormManager.managerManager.imgUrlCubit;

  TextFieldCubit get operatingHoursDayFieldCubit =>
      branchFormManager.operatingHoursManager.dayCubit;

  TextFieldCubit get operatingHoursOpenTimeFieldCubit =>
      branchFormManager.operatingHoursManager.openTimeCubit;

  TextFieldCubit get operatingHoursCloseTimeFieldCubit =>
      branchFormManager.operatingHoursManager.closeTimeCubit;

  SwitchCubit get operatingHoursIsClosedSwitchCubit =>
      branchFormManager.operatingHoursManager.isClosedCubit;

  EnumOptionCubit<BranchStatus> get statusNameFieldCubit =>
      branchFormManager.statusManager.nameCubit;

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  void clear() {
    branchFormManager.clear();
    emit(const EditBranchState());
  }

  void initialize(BranchEntity? branch) {
    final bool isUpdate = branch?.id != null;
    final String? shopId = shopSelectionCubit.selectedShop?.id;

    emit(
      state.copyWith(
        isUpdate: isUpdate,
        branchId: branch?.id,
        shopId: shopId,
      ),
    );

    if (!isUpdate || branch == null) return;

    branchNameFieldCubit.onChanged(branch.branchName);

    branchCodeFieldCubit.onChanged(branch.branchCode);

    phoneFieldCubit.onChanged(branch.phone);

    isMainBranchSwitchCubit.toggle(value: branch.isMainBranch);

    addressStreetFieldCubit.onChanged(branch.address?.street);

    addressCityFieldCubit.onChanged(branch.address?.city);

    addressAreaFieldCubit.onChanged(branch.address?.area);

    managerIdFieldCubit.onChanged(branch.manager?.id);

    managerNameFieldCubit.onChanged(branch.manager?.name);

    managerImgUrlFieldCubit.onChanged(branch.manager?.imgUrl);

    operatingHoursDayFieldCubit.onChanged(branch.operatingHours?.day);

    operatingHoursOpenTimeFieldCubit.onChanged(branch.operatingHours?.openTime);

    operatingHoursCloseTimeFieldCubit
        .onChanged(branch.operatingHours?.closeTime);

    operatingHoursIsClosedSwitchCubit.toggle(
        value: branch.operatingHours?.isClosed);
  }

  // -------- Submit Branch Edit Form -------------
  void submitBranchForm({String? branchId}) {
    final isValidForm = (formKey.currentState?.validate() ?? false) &&
        branchFormManager.validate(isCreating: branchId == null);

    if (!isValidForm) {
      emit(state.copyWith(
          formStatus: const SubmissionFailed('Branch Form validation failed')));
      return;
    }

    submit(branchId: branchId);
  }

  // ----- Save / Update the Branch Entity -------
  Future<void> submit({String? branchId}) async {
    final BranchFormData? branchFormData =
        _buildBranchFormData(branchId: branchId);

    if (branchFormData == null) {
      emit(state.copyWith(
          formStatus: const SubmissionFailed('Invalid Branch Form Data')));
      return;
    }

    emit(state.copyWith(formStatus: FormSubmitting()));

    try {
      if (branchId == null) {
        branchId = await branchDataManager.saveBranchInfo(
            branchFormData: branchFormData);
      } else {
        await branchDataManager.updateBranchInfo(
            branchFormData: branchFormData);
      }

      emit(state.copyWith(formStatus: SubmissionSuccess()));

      //// back from the form screen
      // navigator.goBack();
    } catch (e) {
      emit(state.copyWith(formStatus: SubmissionFailed(e.toString())));
    }
  }

  BranchFormData? _buildBranchFormData({String? branchId}) {
    final BranchEntity? branchEntity = branchFormManager.getBranchEntity(
      branchId: branchId ?? state.branchId,
    );

    return branchDataBuilder.buildFormData(
      branchEntity: branchEntity,
      shopId: state.shopId,
    );
  }
}
