part of 'order_delete_cubit.dart';

class OrderDeleteState extends Equatable {
  final FormSubmissionState formStatus;

  const OrderDeleteState({this.formStatus = const InitialFormState()});

  OrderDeleteState copyWith({FormSubmissionState? formStatus}) =>
      OrderDeleteState(formStatus: formStatus ?? this.formStatus);

  @override
  List<Object?> get props => [formStatus];
}
