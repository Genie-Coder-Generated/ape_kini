import 'package:staff/data/enums/staff_role.dart';

import 'package:staff/data/enums/employment_status.dart';

import 'package:staff/data/enums/working_status.dart';

import 'package:flutter/material.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:navigation_without_context/navigation_without_context.dart';
import 'package:staff/applications/data/builders/i_builder/i_staff_data_builder.dart';
import 'package:staff/applications/data/models/staff_form_data.dart';
import 'package:staff/applications/managers/staff_data_manager.dart';
import 'package:staff/applications/managers/staff_form_manager.dart';

import 'package:data_parser/data_parser.dart';

import 'package:staff/applications/managers/staff_image_state_manager.dart';

import 'package:reusable_editor/reusable_editor.dart';
import 'package:submission_state/submission_state.dart';
import 'package:staff/staff.dart';

part 'edit_staff_state.dart';

class EditStaffCubit extends Cubit<EditStaffState> {
  EditStaffCubit({
    required this.staffFormManager,
    required this.staffDataManager,
    required this.staffDataBuilder,
    required this.staffImageStateManager,
    required this.shopSelectionCubit,
  }) : super(const EditStaffState());

  // ------- Field declarations -------
  final StaffFormManager staffFormManager;
  final StaffDataManager staffDataManager;
  final IStaffDataBuilder staffDataBuilder;

  final StaffImageStateManager staffImageStateManager;

  final ShopSelectionCubit shopSelectionCubit;

  ImageFieldCubit get imgUrlFieldCubit => staffFormManager.imgUrlCubit;

  TextFieldCubit get nameFieldCubit => staffFormManager.nameCubit;

  TextFieldCubit get emailFieldCubit => staffFormManager.emailCubit;

  TextFieldCubit get phoneFieldCubit => staffFormManager.phoneCubit;

  TextFieldCubit get ratingFieldCubit => staffFormManager.ratingCubit;

  SwitchCubit get isOnlineSwitchCubit => staffFormManager.isOnlineCubit;

  SwitchCubit get accessPermissionCanSellSwitchCubit =>
      staffFormManager.accessPermissionManager.canSellCubit;

  SwitchCubit get accessPermissionCanApproveOrdersSwitchCubit =>
      staffFormManager.accessPermissionManager.canApproveOrdersCubit;

  SwitchCubit get accessPermissionCanViewReportsSwitchCubit =>
      staffFormManager.accessPermissionManager.canViewReportsCubit;

  SwitchCubit get accessPermissionCanManageStaffSwitchCubit =>
      staffFormManager.accessPermissionManager.canManageStaffCubit;

  EnumOptionCubit<StaffRole> get staffRoleNameFieldCubit =>
      staffFormManager.staffRoleManager.nameCubit;

  EnumOptionCubit<EmploymentStatus> get employmentStatusNameFieldCubit =>
      staffFormManager.employmentStatusManager.nameCubit;

  EnumOptionCubit<WorkingStatus> get workingStatusNameFieldCubit =>
      staffFormManager.workingStatusManager.nameCubit;

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  void clear() {
    staffFormManager.clear();
    emit(const EditStaffState());
  }

  void initialize(StaffEntity? staff) {
    final bool isUpdate = staff?.userId != null;
    final String? shopId = shopSelectionCubit.selectedShop?.id;

    emit(
      state.copyWith(
        isUpdate: isUpdate,
        staffId: staff?.userId,
        shopId: shopId,
      ),
    );

    if (!isUpdate || staff == null) return;

    nameFieldCubit.onChanged(staff.name);

    emailFieldCubit.onChanged(staff.email);

    phoneFieldCubit.onChanged(staff.phone);

    ratingFieldCubit.onChanged(staff.rating?.toFormattedString());

    isOnlineSwitchCubit.toggle(value: staff.isOnline);

    accessPermissionCanSellSwitchCubit.toggle(
        value: staff.accessPermission?.canSell);

    accessPermissionCanApproveOrdersSwitchCubit.toggle(
        value: staff.accessPermission?.canApproveOrders);

    accessPermissionCanViewReportsSwitchCubit.toggle(
        value: staff.accessPermission?.canViewReports);

    accessPermissionCanManageStaffSwitchCubit.toggle(
        value: staff.accessPermission?.canManageStaff);
  }

  // -------- Submit Staff Edit Form -------------
  void submitStaffForm({String? staffId}) {
    final isValidForm = (formKey.currentState?.validate() ?? false) &&
        staffFormManager.validate(isCreating: staffId == null);

    if (!isValidForm) {
      emit(state.copyWith(
          formStatus: const SubmissionFailed('Staff Form validation failed')));
      return;
    }

    submit(staffId: staffId);
  }

  // ----- Save / Update the Staff Entity -------
  Future<void> submit({String? staffId}) async {
    final StaffFormData? staffFormData = _buildStaffFormData(staffId: staffId);

    if (staffFormData == null) {
      emit(state.copyWith(
          formStatus: const SubmissionFailed('Invalid Staff Form Data')));
      return;
    }

    emit(state.copyWith(formStatus: FormSubmitting()));

    try {
      if (staffId == null) {
        staffId =
            await staffDataManager.saveStaffInfo(staffFormData: staffFormData);
      } else {
        await staffDataManager.updateStaffInfo(staffFormData: staffFormData);
      }

      await staffImageStateManager.uploadImage(
        staffId: staffId,
        shopId: state.shopId,
        pickedFile: staffFormManager.imgUrlPickedFile,
        cubit: imgUrlFieldCubit,
      );

      emit(state.copyWith(formStatus: SubmissionSuccess()));

      //// back from the form screen
      // navigator.goBack();
    } catch (e) {
      emit(state.copyWith(formStatus: SubmissionFailed(e.toString())));
    }
  }

  StaffFormData? _buildStaffFormData({String? staffId}) {
    final StaffEntity? staffEntity = staffFormManager.getStaffEntity(
      staffId: staffId ?? state.staffId,
    );

    return staffDataBuilder.buildFormData(
      staffEntity: staffEntity,
      shopId: state.shopId,
    );
  }
}
