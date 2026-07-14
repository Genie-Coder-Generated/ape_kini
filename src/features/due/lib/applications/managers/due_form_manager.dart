import 'package:due/domain/entities/due_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:flutter/foundation.dart';

import 'package:staff/domain/entities/staff_entity.dart';

import 'package:data_parser/data_parser.dart';

import 'package:cross_file/cross_file.dart';

class DueFormManager {
  DueFormManager({
    required this.imgUrlFieldCubit,
    required this.detailsFieldCubit,
    required this.amountFieldCubit,
  });

  // ------- Declare Fields -------

  final ImageFieldCubit imgUrlFieldCubit;

  final TextFieldCubit detailsFieldCubit;

  final TextFieldCubit amountFieldCubit;

  // ------- Getters -------

  ImageFieldCubit get imgUrlCubit => imgUrlFieldCubit;

  TextFieldCubit get detailsCubit => detailsFieldCubit;

  TextFieldCubit get amountCubit => amountFieldCubit;

  // ------- Value getters -------

  String? get imgUrl => imgUrlFieldCubit.state.imageUrl;
  XFile? get imgUrlPickedFile => imgUrlFieldCubit.state.pickedFile;

  String? get details => detailsFieldCubit.state.value;

  double? get amount => amountFieldCubit.state.value?.toDouble();

  /// Validate fields
  /// isCreating = true → validate all fields
  /// isCreating = false → validate only dirty fields
  bool validate({required bool isCreating}) {
    final errors = [
      amountFieldCubit.validate(force: isCreating),
    ];

    return errors.every((error) => error == null || error == true);
  }

  // ------- Clear all -------
  void clear() {
    imgUrlFieldCubit.clear();

    detailsFieldCubit.clear();

    amountFieldCubit.clear();

    debugPrint('DueFormManager | clear |'
        '\n imgUrlPickedFile: ${imgUrlFieldCubit.state.pickedFile?.path}'
        '\n details: ${detailsFieldCubit.state.value}'
        '\n amount: ${amountFieldCubit.state.value}');
  }

  /// ------- Get DueEntity from form -------
  DueEntity? getDueEntity({
    String? dueId,
    StaffEntity? createdBy,
  }) {
    // Validation is only required if creating a new due
    final bool isCreating = dueId == null;

    if (!validate(isCreating: isCreating)) return null;

    return DueEntity(
      id: dueId,
      imgUrl: imgUrl,
      details: details,
      amount: amount,
      createdAt: isCreating ? DateTime.now() : null,
      updatedAt: DateTime.now(),
      createdBy: createdBy,
    );
  }
}
