part of 'order_item_delete_cubit.dart';

class OrderItemDeleteState extends Equatable {
  final FormSubmissionState formStatus;

  const OrderItemDeleteState({this.formStatus = const InitialFormState()});

  OrderItemDeleteState copyWith({FormSubmissionState? formStatus}) =>
      OrderItemDeleteState(formStatus: formStatus ?? this.formStatus);

  @override
  List<Object?> get props => [formStatus];
}
