part of 'edit_delivery_history_cubit.dart';

class EditDeliveryHistoryState extends Equatable {
  final FormSubmissionState formStatus;
  final bool isUpdate;
  final String? deliveryHistoryId;
  final String? riderId;

  const EditDeliveryHistoryState({
    this.formStatus = const InitialFormState(),
    this.isUpdate = false,
    this.deliveryHistoryId,
    this.riderId,
  });

  EditDeliveryHistoryState copyWith({
    FormSubmissionState? formStatus,
    bool? isUpdate,
    String? deliveryHistoryId,
    String? riderId,
  }) {
    return EditDeliveryHistoryState(
      formStatus: formStatus ?? this.formStatus,
      isUpdate: isUpdate ?? this.isUpdate,
      deliveryHistoryId: deliveryHistoryId ?? this.deliveryHistoryId,
      riderId: riderId ?? this.riderId,
    );
  }

  @override
  List<Object?> get props => [
        formStatus,
        isUpdate,
        deliveryHistoryId,
        riderId,
      ];
}
