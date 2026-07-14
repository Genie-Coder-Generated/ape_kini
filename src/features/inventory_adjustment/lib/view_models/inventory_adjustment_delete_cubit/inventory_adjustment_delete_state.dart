part of 'inventory_adjustment_delete_cubit.dart';

class InventoryAdjustmentDeleteState extends Equatable {
  final FormSubmissionState formStatus;

  const InventoryAdjustmentDeleteState(
      {this.formStatus = const InitialFormState()});

  InventoryAdjustmentDeleteState copyWith({FormSubmissionState? formStatus}) =>
      InventoryAdjustmentDeleteState(formStatus: formStatus ?? this.formStatus);

  @override
  List<Object?> get props => [formStatus];
}
