import 'package:product_review/data/enums/review_status.dart';

import 'package:review/domain/entities/review_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:flutter/foundation.dart';

import 'package:common/domain/entities/profile_entity.dart';

import 'package:data_parser/data_parser.dart';

import 'package:cross_file/cross_file.dart';

class ReviewFormManager {
  ReviewFormManager({
    required this.imagesFieldCubit,
    required this.titleFieldCubit,
    required this.helpfulCountFieldCubit,
    required this.ratingFieldCubit,
    required this.reviewStatusFieldCubit,
    required this.commentFieldCubit,
  });

  // ------- Declare Fields -------

  final List<ImageFieldCubit> imagesFieldCubit;

  final TextFieldCubit titleFieldCubit;

  final TextFieldCubit helpfulCountFieldCubit;

  final TextFieldCubit ratingFieldCubit;

  final EnumOptionCubit<ReviewStatus> reviewStatusFieldCubit;

  final TextFieldCubit commentFieldCubit;

  // ------- Getters -------

  List<ImageFieldCubit> get imagesCubit => imagesFieldCubit;

  TextFieldCubit get titleCubit => titleFieldCubit;

  TextFieldCubit get helpfulCountCubit => helpfulCountFieldCubit;

  TextFieldCubit get ratingCubit => ratingFieldCubit;

  EnumOptionCubit<ReviewStatus> get reviewStatusCubit => reviewStatusFieldCubit;

  TextFieldCubit get commentCubit => commentFieldCubit;

  // ------- Value getters -------

  List<String>? get images => imagesFieldCubit
      .map((cubit) => cubit.state.imageUrl)
      .whereType<String>()
      .toList();
  List<XFile>? get imagesPickedFiles => imagesFieldCubit
      .map((cubit) => cubit.state.pickedFile)
      .whereType<XFile>()
      .toList();

  String? get title => titleFieldCubit.state.value;

  int? get helpfulCount => helpfulCountFieldCubit.state.value?.toInt();

  double? get rating => ratingFieldCubit.state.value?.toDouble();

  ReviewStatus? get reviewStatus =>
      reviewStatusFieldCubit.state.selectedOption?.type;

  String? get comment => commentFieldCubit.state.value;

  /// Validate fields
  /// isCreating = true → validate all fields
  /// isCreating = false → validate only dirty fields
  bool validate({required bool isCreating}) {
    final errors = [];

    return errors.every((error) => error == null || error == true);
  }

  // ------- Clear all -------
  void clear() {
    for (final cubit in imagesFieldCubit) {
      cubit.clear();
    }

    titleFieldCubit.clear();

    helpfulCountFieldCubit.clear();

    ratingFieldCubit.clear();

    reviewStatusFieldCubit.unSelectOption();

    commentFieldCubit.clear();

    debugPrint('ReviewFormManager | clear |'
        '\n imagesPickedFiles count: ${imagesPickedFiles?.length ?? 0}'
        '\n title: ${titleFieldCubit.state.value}'
        '\n helpfulCount: ${helpfulCountFieldCubit.state.value}'
        '\n rating: ${ratingFieldCubit.state.value}'
        '\n reviewStatus: ${reviewStatusFieldCubit.state.selectedOption?.type?.name}'
        '\n comment: ${commentFieldCubit.state.value}');
  }

  /// ------- Get ReviewEntity from form -------
  ReviewEntity? getReviewEntity({
    String? reviewId,
  }) {
    // Validation is only required if creating a new review
    final bool isCreating = reviewId == null;

    if (!validate(isCreating: isCreating)) return null;

    return ReviewEntity(
      images: images,
      id: reviewId,
      title: title,
      helpfulCount: helpfulCount,
      rating: rating,
      createdAt: isCreating ? DateTime.now() : null,
      reviewStatus: reviewStatus,
      comment: comment,
    );
  }
}
