import 'package:shop/domain/entities/contact_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:flutter/foundation.dart';

class ContactFormManager {
  ContactFormManager({
    required this.emailFieldCubit,
    required this.phoneFieldCubit,
    required this.websiteUrlFieldCubit,
  });

  // ------- Declare Fields -------

  final TextFieldCubit emailFieldCubit;

  final TextFieldCubit phoneFieldCubit;

  final TextFieldCubit websiteUrlFieldCubit;

  // ------- Getters -------

  TextFieldCubit get emailCubit => emailFieldCubit;

  TextFieldCubit get phoneCubit => phoneFieldCubit;

  TextFieldCubit get websiteUrlCubit => websiteUrlFieldCubit;

  // ------- Value getters -------

  String? get email => emailFieldCubit.state.value;

  String? get phone => phoneFieldCubit.state.value;

  String? get websiteUrl => websiteUrlFieldCubit.state.value;

  /// Validate fields
  /// isCreating = true → validate all fields
  /// isCreating = false → validate only dirty fields
  bool validate({required bool isCreating}) {
    final errors = [];

    return errors.every((error) => error == null || error == true);
  }

  // ------- Clear all -------
  void clear() {
    emailFieldCubit.clear();

    phoneFieldCubit.clear();

    websiteUrlFieldCubit.clear();

    debugPrint('ContactFormManager | clear |'
        '\n email: ${emailFieldCubit.state.value}'
        '\n phone: ${phoneFieldCubit.state.value}'
        '\n websiteUrl: ${websiteUrlFieldCubit.state.value}');
  }

  /// ------- Get ContactEntity from form -------
  ContactEntity? getContactEntity({
    String? shopId,
  }) {
    // Validation is only required if creating a new shop
    final bool isCreating = shopId == null;

    if (!validate(isCreating: isCreating)) return null;

    return ContactEntity(
      email: email,
      phone: phone,
      websiteUrl: websiteUrl,
    );
  }
}
