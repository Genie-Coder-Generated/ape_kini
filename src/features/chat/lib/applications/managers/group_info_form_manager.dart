import 'package:chat/domain/entities/group_info_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:flutter/foundation.dart';

import 'package:cross_file/cross_file.dart';

class GroupInfoFormManager {
  GroupInfoFormManager({
    required this.imageUrlFieldCubit,
    required this.titleFieldCubit,
    required this.descriptionFieldCubit,
  });

  // ------- Declare Fields -------

  final ImageFieldCubit imageUrlFieldCubit;

  final TextFieldCubit titleFieldCubit;

  final TextFieldCubit descriptionFieldCubit;

  // ------- Getters -------

  ImageFieldCubit get imageUrlCubit => imageUrlFieldCubit;

  TextFieldCubit get titleCubit => titleFieldCubit;

  TextFieldCubit get descriptionCubit => descriptionFieldCubit;

  // ------- Value getters -------

  String? get imageUrl => imageUrlFieldCubit.state.imageUrl;
  XFile? get imageUrlPickedFile => imageUrlFieldCubit.state.pickedFile;

  String? get title => titleFieldCubit.state.value;

  String? get description => descriptionFieldCubit.state.value;

  /// Validate fields
  /// isCreating = true → validate all fields
  /// isCreating = false → validate only dirty fields
  bool validate({required bool isCreating}) {
    final errors = [
      imageUrlFieldCubit.validate(force: isCreating),
    ];

    return errors.every((error) => error == null || error == true);
  }

  // ------- Clear all -------
  void clear() {
    imageUrlFieldCubit.clear();

    titleFieldCubit.clear();

    descriptionFieldCubit.clear();

    debugPrint('GroupInfoFormManager | clear |'
        '\n imageUrlPickedFile: ${imageUrlFieldCubit.state.pickedFile?.path}'
        '\n title: ${titleFieldCubit.state.value}'
        '\n description: ${descriptionFieldCubit.state.value}');
  }

  /// ------- Get GroupInfoEntity from form -------
  GroupInfoEntity? getGroupInfoEntity({
    String? chatId,
  }) {
    // Validation is only required if creating a new chat
    final bool isCreating = chatId == null;

    if (!validate(isCreating: isCreating)) return null;

    return GroupInfoEntity(
      imageUrl: imageUrl,
      title: title,
    );
  }
}
