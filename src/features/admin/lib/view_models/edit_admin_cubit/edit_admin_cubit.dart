import 'package:flutter/material.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:navigation_without_context/navigation_without_context.dart';
import 'package:admin/applications/data/builders/i_builder/i_admin_data_builder.dart';
import 'package:admin/applications/data/models/admin_form_data.dart';
import 'package:admin/applications/managers/admin_data_manager.dart';
import 'package:admin/applications/managers/admin_form_manager.dart';

import 'package:admin/applications/managers/admin_image_state_manager.dart';

import 'package:reusable_editor/reusable_editor.dart';
import 'package:submission_state/submission_state.dart';
import 'package:admin/admin.dart';

part 'edit_admin_state.dart';

class EditAdminCubit extends Cubit<EditAdminState> {
  EditAdminCubit({
    required this.adminFormManager,
    required this.adminDataManager,
    required this.adminDataBuilder,
    required this.adminImageStateManager,
  }) : super(const EditAdminState());

  // ------- Field declarations -------
  final AdminFormManager adminFormManager;
  final AdminDataManager adminDataManager;
  final IAdminDataBuilder adminDataBuilder;

  final AdminImageStateManager adminImageStateManager;

  ImageFieldCubit get imgUrlFieldCubit => adminFormManager.imgUrlCubit;

  TextFieldCubit get nameFieldCubit => adminFormManager.nameCubit;

  TextFieldCubit get phoneFieldCubit => adminFormManager.phoneCubit;

  SwitchCubit get isAvailableSwitchCubit => adminFormManager.isAvailableCubit;

  TextFieldCubit get addressStreetFieldCubit =>
      adminFormManager.addressManager.streetCubit;

  TextFieldCubit get addressCityFieldCubit =>
      adminFormManager.addressManager.cityCubit;

  TextFieldCubit get addressAreaFieldCubit =>
      adminFormManager.addressManager.areaCubit;

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  void clear() {
    adminFormManager.clear();
    emit(const EditAdminState());
  }

  void initialize(AdminEntity? admin) {
    final bool isUpdate = admin?.id != null;

    emit(
      state.copyWith(
        isUpdate: isUpdate,
        adminId: admin?.id,
      ),
    );

    if (!isUpdate || admin == null) return;

    nameFieldCubit.onChanged(admin.name);

    phoneFieldCubit.onChanged(admin.phone);

    isAvailableSwitchCubit.toggle(value: admin.isAvailable);

    addressStreetFieldCubit.onChanged(admin.address?.street);

    addressCityFieldCubit.onChanged(admin.address?.city);

    addressAreaFieldCubit.onChanged(admin.address?.area);
  }

  // -------- Submit Admin Edit Form -------------
  void submitAdminForm({String? adminId}) {
    final isValidForm = (formKey.currentState?.validate() ?? false) &&
        adminFormManager.validate(isCreating: adminId == null);

    if (!isValidForm) {
      emit(state.copyWith(
          formStatus: const SubmissionFailed('Admin Form validation failed')));
      return;
    }

    submit(adminId: adminId);
  }

  // ----- Save / Update the Admin Entity -------
  Future<void> submit({String? adminId}) async {
    final AdminFormData? adminFormData = _buildAdminFormData(adminId: adminId);

    if (adminFormData == null) {
      emit(state.copyWith(
          formStatus: const SubmissionFailed('Invalid Admin Form Data')));
      return;
    }

    emit(state.copyWith(formStatus: FormSubmitting()));

    try {
      if (adminId == null) {
        adminId =
            await adminDataManager.saveAdminInfo(adminFormData: adminFormData);
      } else {
        await adminDataManager.updateAdminInfo(adminFormData: adminFormData);
      }

      await adminImageStateManager.uploadImage(
        adminId: adminId,
        pickedFile: adminFormManager.imgUrlPickedFile,
        cubit: imgUrlFieldCubit,
      );

      emit(state.copyWith(formStatus: SubmissionSuccess()));

      //// back from the form screen
      // navigator.goBack();
    } catch (e) {
      emit(state.copyWith(formStatus: SubmissionFailed(e.toString())));
    }
  }

  AdminFormData? _buildAdminFormData({String? adminId}) {
    final AdminEntity? adminEntity = adminFormManager.getAdminEntity(
      adminId: adminId ?? state.adminId,
    );

    return adminDataBuilder.buildFormData(
      adminEntity: adminEntity,
    );
  }
}
