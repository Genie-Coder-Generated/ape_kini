part of 'edit_cash_cubit.dart';

class EditCashState extends Equatable {
  final FormSubmissionState formStatus;
  final bool isUpdate;
  final String? cashId;
  final String? shopId;
  final String? branchId;

  const EditCashState({
    this.formStatus = const InitialFormState(),
    this.isUpdate = false,
    this.cashId,
    this.shopId,
    this.branchId,
  });

  EditCashState copyWith({
    FormSubmissionState? formStatus,
    bool? isUpdate,
    String? cashId,
    String? shopId,
    String? branchId,
  }) {
    return EditCashState(
      formStatus: formStatus ?? this.formStatus,
      isUpdate: isUpdate ?? this.isUpdate,
      cashId: cashId ?? this.cashId,
      shopId: shopId ?? this.shopId,
      branchId: branchId ?? this.branchId,
    );
  }

  @override
  List<Object?> get props => [
        formStatus,
        isUpdate,
        cashId,
        shopId,
        branchId,
      ];
}
