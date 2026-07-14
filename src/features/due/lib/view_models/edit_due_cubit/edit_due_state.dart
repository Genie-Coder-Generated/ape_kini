part of 'edit_due_cubit.dart';

class EditDueState extends Equatable {
  final FormSubmissionState formStatus;
  final bool isUpdate;
  final String? dueId;
  final String? shopId;
  final String? customerId;

  const EditDueState({
    this.formStatus = const InitialFormState(),
    this.isUpdate = false,
    this.dueId,
    this.shopId,
    this.customerId,
  });

  EditDueState copyWith({
    FormSubmissionState? formStatus,
    bool? isUpdate,
    String? dueId,
    String? shopId,
    String? customerId,
  }) {
    return EditDueState(
      formStatus: formStatus ?? this.formStatus,
      isUpdate: isUpdate ?? this.isUpdate,
      dueId: dueId ?? this.dueId,
      shopId: shopId ?? this.shopId,
      customerId: customerId ?? this.customerId,
    );
  }

  @override
  List<Object?> get props => [
        formStatus,
        isUpdate,
        dueId,
        shopId,
        customerId,
      ];
}
