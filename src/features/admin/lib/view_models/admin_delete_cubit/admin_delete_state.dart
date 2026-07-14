part of 'admin_delete_cubit.dart';

class AdminDeleteState extends Equatable {
  final FormSubmissionState formStatus;

  const AdminDeleteState({this.formStatus = const InitialFormState()});

  AdminDeleteState copyWith({FormSubmissionState? formStatus}) =>
      AdminDeleteState(formStatus: formStatus ?? this.formStatus);

  @override
  List<Object?> get props => [formStatus];
}
