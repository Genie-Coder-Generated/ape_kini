import 'package:product_review/domain/entities/review_helpful_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:flutter/foundation.dart';

class ReviewHelpfulFormManager {
  ReviewHelpfulFormManager({
    required this.isHelpfulSwitchCubit,
  });

  // ------- Declare Fields -------

  final SwitchCubit isHelpfulSwitchCubit;

  // ------- Getters -------

  SwitchCubit get isHelpfulCubit => isHelpfulSwitchCubit;

  // ------- Value getters -------

  bool? get isHelpful => isHelpfulSwitchCubit.state.value;

  /// Validate fields
  /// isCreating = true → validate all fields
  /// isCreating = false → validate only dirty fields
  bool validate({required bool isCreating}) {
    final errors = [];

    return errors.every((error) => error == null || error == true);
  }

  // ------- Clear all -------
  void clear() {
    isHelpfulSwitchCubit.clear();

    debugPrint('ReviewHelpfulFormManager | clear |'
        '\n isHelpful: ${isHelpfulSwitchCubit.state.value}');
  }

  /// ------- Get ReviewHelpfulEntity from form -------
  ReviewHelpfulEntity? getReviewHelpfulEntity({
    String? productReviewId,
  }) {
    // Validation is only required if creating a new productReview
    final bool isCreating = productReviewId == null;

    if (!validate(isCreating: isCreating)) return null;

    return ReviewHelpfulEntity(
      userId: productReviewId,
      isHelpful: isHelpful,
      markedAt: isCreating ? DateTime.now() : null,
    );
  }
}
