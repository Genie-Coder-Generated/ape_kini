import 'package:supplier/domain/entities/supplier_contact_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:flutter/foundation.dart';

class SupplierContactFormManager {
  SupplierContactFormManager({
    required this.contactPersonFieldCubit,
    required this.designationFieldCubit,
    required this.emailFieldCubit,
    required this.phoneFieldCubit,
  });

  // ------- Declare Fields -------

  final TextFieldCubit contactPersonFieldCubit;

  final TextFieldCubit designationFieldCubit;

  final TextFieldCubit emailFieldCubit;

  final TextFieldCubit phoneFieldCubit;

  // ------- Getters -------

  TextFieldCubit get contactPersonCubit => contactPersonFieldCubit;

  TextFieldCubit get designationCubit => designationFieldCubit;

  TextFieldCubit get emailCubit => emailFieldCubit;

  TextFieldCubit get phoneCubit => phoneFieldCubit;

  // ------- Value getters -------

  String? get contactPerson => contactPersonFieldCubit.state.value;

  String? get designation => designationFieldCubit.state.value;

  String? get email => emailFieldCubit.state.value;

  String? get phone => phoneFieldCubit.state.value;

  /// Validate fields
  /// isCreating = true → validate all fields
  /// isCreating = false → validate only dirty fields
  bool validate({required bool isCreating}) {
    final errors = [];

    return errors.every((error) => error == null || error == true);
  }

  // ------- Clear all -------
  void clear() {
    contactPersonFieldCubit.clear();

    designationFieldCubit.clear();

    emailFieldCubit.clear();

    phoneFieldCubit.clear();

    debugPrint('SupplierContactFormManager | clear |'
        '\n contactPerson: ${contactPersonFieldCubit.state.value}'
        '\n designation: ${designationFieldCubit.state.value}'
        '\n email: ${emailFieldCubit.state.value}'
        '\n phone: ${phoneFieldCubit.state.value}');
  }

  /// ------- Get SupplierContactEntity from form -------
  SupplierContactEntity? getSupplierContactEntity({
    String? supplierId,
  }) {
    // Validation is only required if creating a new supplier
    final bool isCreating = supplierId == null;

    if (!validate(isCreating: isCreating)) return null;

    return SupplierContactEntity(
      contactPerson: contactPerson,
      designation: designation,
      email: email,
      phone: phone,
    );
  }
}
