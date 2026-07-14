part of 'document_delete_cubit.dart';

class DocumentDeleteState extends Equatable {
  final FormSubmissionState formStatus;

  const DocumentDeleteState({this.formStatus = const InitialFormState()});

  DocumentDeleteState copyWith({FormSubmissionState? formStatus}) =>
      DocumentDeleteState(formStatus: formStatus ?? this.formStatus);

  @override
  List<Object?> get props => [formStatus];
}
