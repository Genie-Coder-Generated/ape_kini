part of 'edit_document_cubit.dart';

class EditDocumentState extends Equatable {
  final FormSubmissionState formStatus;
  final bool isUpdate;
  final String? documentId;
  final String? riderId;

  const EditDocumentState({
    this.formStatus = const InitialFormState(),
    this.isUpdate = false,
    this.documentId,
    this.riderId,
  });

  EditDocumentState copyWith({
    FormSubmissionState? formStatus,
    bool? isUpdate,
    String? documentId,
    String? riderId,
  }) {
    return EditDocumentState(
      formStatus: formStatus ?? this.formStatus,
      isUpdate: isUpdate ?? this.isUpdate,
      documentId: documentId ?? this.documentId,
      riderId: riderId ?? this.riderId,
    );
  }

  @override
  List<Object?> get props => [
        formStatus,
        isUpdate,
        documentId,
        riderId,
      ];
}
