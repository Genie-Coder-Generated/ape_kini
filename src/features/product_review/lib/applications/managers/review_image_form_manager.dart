import 'package:product_review/domain/entities/review_image_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:flutter/foundation.dart';

import 'package:cross_file/cross_file.dart';

class ReviewImageFormManager {
  ReviewImageFormManager({
    required this.imageUrlFieldCubit,
    required this.captionFieldCubit,
  });

  // ------- Declare Fields -------

  final ImageFieldCubit imageUrlFieldCubit;

  final TextFieldCubit captionFieldCubit;

  // ------- Getters -------

  ImageFieldCubit get imageUrlCubit => imageUrlFieldCubit;

  TextFieldCubit get captionCubit => captionFieldCubit;

  // ------- Value getters -------

  String? get imageUrl => imageUrlFieldCubit.state.imageUrl;
  XFile? get imageUrlPickedFile => imageUrlFieldCubit.state.pickedFile;

  String? get caption => captionFieldCubit.state.value;

  /// Validate fields
  /// isCreating = true → validate all fields
  /// isCreating = false → validate only dirty fields
  bool validate({required bool isCreating}) {
    final errors = [];

    return errors.every((error) => error == null || error == true);
  }

  // ------- Clear all -------
  void clear() {
    imageUrlFieldCubit.clear();

    captionFieldCubit.clear();

    debugPrint('ReviewImageFormManager | clear |'
        '\n imageUrlPickedFile: ${imageUrlFieldCubit.state.pickedFile?.path}'
        '\n caption: ${captionFieldCubit.state.value}');
  }

  /// ------- Get ReviewImageEntity from form -------
  ReviewImageEntity? getReviewImageEntity({
    String? productReviewId,
  }) {
    // Validation is only required if creating a new productReview
    final bool isCreating = productReviewId == null;

    if (!validate(isCreating: isCreating)) return null;

    return ReviewImageEntity(
      imageUrl: imageUrl,
      caption: caption,
    );
  }
}
