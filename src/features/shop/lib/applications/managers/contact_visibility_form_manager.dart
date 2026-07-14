import 'package:shop/domain/entities/contact_visibility_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:flutter/foundation.dart';

class ContactVisibilityFormManager {
  ContactVisibilityFormManager({
    required this.showPhoneSwitchCubit,
    required this.showEmailSwitchCubit,
  });

  // ------- Declare Fields -------

  final SwitchCubit showPhoneSwitchCubit;

  final SwitchCubit showEmailSwitchCubit;

  // ------- Getters -------

  SwitchCubit get showPhoneCubit => showPhoneSwitchCubit;

  SwitchCubit get showEmailCubit => showEmailSwitchCubit;

  // ------- Value getters -------

  bool? get showPhone => showPhoneSwitchCubit.state.value;

  bool? get showEmail => showEmailSwitchCubit.state.value;

  /// Validate fields
  /// isCreating = true → validate all fields
  /// isCreating = false → validate only dirty fields
  bool validate({required bool isCreating}) {
    final errors = [];

    return errors.every((error) => error == null || error == true);
  }

  // ------- Clear all -------
  void clear() {
    showPhoneSwitchCubit.clear();

    showEmailSwitchCubit.clear();

    debugPrint('ContactVisibilityFormManager | clear |'
        '\n showPhone: ${showPhoneSwitchCubit.state.value}'
        '\n showEmail: ${showEmailSwitchCubit.state.value}');
  }

  /// ------- Get ContactVisibilityEntity from form -------
  ContactVisibilityEntity? getContactVisibilityEntity({
    String? shopId,
  }) {
    // Validation is only required if creating a new shop
    final bool isCreating = shopId == null;

    if (!validate(isCreating: isCreating)) return null;

    return ContactVisibilityEntity(
      showPhone: showPhone,
      showEmail: showEmail,
    );
  }
}
