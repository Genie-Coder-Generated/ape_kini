import 'package:product_category/domain/entities/product_category_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:flutter/foundation.dart';

import 'package:cross_file/cross_file.dart';

class ProductCategoryFormManager {
  ProductCategoryFormManager({
    required this.imageFieldCubit,
    required this.nameFieldCubit,
  });

  // ------- Declare Fields -------

  final ImageFieldCubit imageFieldCubit;

  final TextFieldCubit nameFieldCubit;

  // ------- Getters -------

  ImageFieldCubit get imageCubit => imageFieldCubit;

  TextFieldCubit get nameCubit => nameFieldCubit;

  // ------- Value getters -------

  String? get image => imageFieldCubit.state.imageUrl;
  XFile? get imagePickedFile => imageFieldCubit.state.pickedFile;

  String? get name => nameFieldCubit.state.value;

  /// Validate fields
  /// isCreating = true → validate all fields
  /// isCreating = false → validate only dirty fields
  bool validate({required bool isCreating}) {
    final errors = [
      imageFieldCubit.validate(force: isCreating),
      nameFieldCubit.validate(force: isCreating),
    ];

    return errors.every((error) => error == null || error == true);
  }

  // ------- Clear all -------
  void clear() {
    imageFieldCubit.clear();

    nameFieldCubit.clear();

    debugPrint('ProductCategoryFormManager | clear |'
        '\n imagePickedFile: ${imageFieldCubit.state.pickedFile?.path}'
        '\n name: ${nameFieldCubit.state.value}');
  }

  /// ------- Get ProductCategoryEntity from form -------
  ProductCategoryEntity? getProductCategoryEntity({
    String? productCategoryId,
  }) {
    // Validation is only required if creating a new productCategory
    final bool isCreating = productCategoryId == null;

    if (!validate(isCreating: isCreating)) return null;

    return ProductCategoryEntity(
      id: productCategoryId,
      image: image,
      name: name,
      createdAt: isCreating ? DateTime.now() : null,
      updatedAt: DateTime.now(),
    );
  }
}
