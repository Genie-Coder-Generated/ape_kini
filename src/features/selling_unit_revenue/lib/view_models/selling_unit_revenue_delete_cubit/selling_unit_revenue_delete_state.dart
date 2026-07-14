part of 'selling_unit_revenue_delete_cubit.dart';

class SellingUnitRevenueDeleteState extends Equatable {
  final FormSubmissionState formStatus;

  const SellingUnitRevenueDeleteState(
      {this.formStatus = const InitialFormState()});

  SellingUnitRevenueDeleteState copyWith({FormSubmissionState? formStatus}) =>
      SellingUnitRevenueDeleteState(formStatus: formStatus ?? this.formStatus);

  @override
  List<Object?> get props => [formStatus];
}
