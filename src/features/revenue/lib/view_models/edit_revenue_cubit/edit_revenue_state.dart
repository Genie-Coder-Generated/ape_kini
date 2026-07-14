part of 'edit_revenue_cubit.dart';

class EditRevenueState extends Equatable {
  final FormSubmissionState formStatus;
  final bool isUpdate;
  final String? revenueId;
  final String? shopId;
  final String? branchId;

  const EditRevenueState({
    this.formStatus = const InitialFormState(),
    this.isUpdate = false,
    this.revenueId,
    this.shopId,
    this.branchId,
  });

  EditRevenueState copyWith({
    FormSubmissionState? formStatus,
    bool? isUpdate,
    String? revenueId,
    String? shopId,
    String? branchId,
  }) {
    return EditRevenueState(
      formStatus: formStatus ?? this.formStatus,
      isUpdate: isUpdate ?? this.isUpdate,
      revenueId: revenueId ?? this.revenueId,
      shopId: shopId ?? this.shopId,
      branchId: branchId ?? this.branchId,
    );
  }

  @override
  List<Object?> get props => [
        formStatus,
        isUpdate,
        revenueId,
        shopId,
        branchId,
      ];
}
