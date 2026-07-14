part of 'inventory_delete_cubit.dart';

class InventoryDeleteState extends Equatable {
  final FormSubmissionState formStatus;

  const InventoryDeleteState({this.formStatus = const InitialFormState()});

  InventoryDeleteState copyWith({FormSubmissionState? formStatus}) =>
      InventoryDeleteState(formStatus: formStatus ?? this.formStatus);

  @override
  List<Object?> get props => [formStatus];
}
