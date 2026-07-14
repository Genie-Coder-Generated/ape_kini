part of 'delivery_history_delete_cubit.dart';

class DeliveryHistoryDeleteState extends Equatable {
  final FormSubmissionState formStatus;

  const DeliveryHistoryDeleteState(
      {this.formStatus = const InitialFormState()});

  DeliveryHistoryDeleteState copyWith({FormSubmissionState? formStatus}) =>
      DeliveryHistoryDeleteState(formStatus: formStatus ?? this.formStatus);

  @override
  List<Object?> get props => [formStatus];
}
