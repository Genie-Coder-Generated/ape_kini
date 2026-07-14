part of 'edit_review_cubit.dart';

class EditReviewState extends Equatable {
  final FormSubmissionState formStatus;
  final bool isUpdate;
  final String? reviewId;
  final String? shopId;
  final String? productId;

  const EditReviewState({
    this.formStatus = const InitialFormState(),
    this.isUpdate = false,
    this.reviewId,
    this.shopId,
    this.productId,
  });

  EditReviewState copyWith({
    FormSubmissionState? formStatus,
    bool? isUpdate,
    String? reviewId,
    String? shopId,
    String? productId,
  }) {
    return EditReviewState(
      formStatus: formStatus ?? this.formStatus,
      isUpdate: isUpdate ?? this.isUpdate,
      reviewId: reviewId ?? this.reviewId,
      shopId: shopId ?? this.shopId,
      productId: productId ?? this.productId,
    );
  }

  @override
  List<Object?> get props => [
        formStatus,
        isUpdate,
        reviewId,
        shopId,
        productId,
      ];
}
