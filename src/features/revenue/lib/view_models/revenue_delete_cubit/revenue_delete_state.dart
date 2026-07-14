part of 'revenue_delete_cubit.dart';

class RevenueDeleteState extends Equatable {
  final FormSubmissionState formStatus;

  const RevenueDeleteState({this.formStatus = const InitialFormState()});

  RevenueDeleteState copyWith({FormSubmissionState? formStatus}) =>
      RevenueDeleteState(formStatus: formStatus ?? this.formStatus);

  @override
  List<Object?> get props => [formStatus];
}
