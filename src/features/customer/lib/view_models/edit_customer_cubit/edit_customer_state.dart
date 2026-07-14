part of 'edit_customer_cubit.dart';

class EditCustomerState extends Equatable {
  final FormSubmissionState formStatus;
  final bool isUpdate;
  final String? customerId;
  final String? shopId;

  const EditCustomerState({
    this.formStatus = const InitialFormState(),
    this.isUpdate = false,
    this.customerId,
    this.shopId,
  });

  EditCustomerState copyWith({
    FormSubmissionState? formStatus,
    bool? isUpdate,
    String? customerId,
    String? shopId,
  }) {
    return EditCustomerState(
      formStatus: formStatus ?? this.formStatus,
      isUpdate: isUpdate ?? this.isUpdate,
      customerId: customerId ?? this.customerId,
      shopId: shopId ?? this.shopId,
    );
  }

  @override
  List<Object?> get props => [
        formStatus,
        isUpdate,
        customerId,
        shopId,
      ];
}
