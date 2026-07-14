part of 'save_document_list_cubit.dart';

abstract class SaveDocumentListState extends Equatable {
  const SaveDocumentListState();
}

class SaveDocumentListInitial extends SaveDocumentListState {
  @override
  List<Object> get props => [];
}

class DocumentSaving extends SaveDocumentListState {
  @override
  List<Object?> get props => [];
}

class DocumentSaved extends SaveDocumentListState {
  final String? documentId;

  const DocumentSaved({this.documentId});
  @override
  List<Object?> get props => [documentId];
}

class DocumentListSaving extends SaveDocumentListState {
  @override
  List<Object?> get props => [];
}

class DocumentListSaved extends SaveDocumentListState {
  @override
  List<Object?> get props => [];
}

class DocumentSavingFailed extends SaveDocumentListState {
  final String message;

  const DocumentSavingFailed({required this.message});
  @override
  List<Object> get props => [message];
}

class DocumentSubmissionFailed extends SaveDocumentListState {
  final String message;

  const DocumentSubmissionFailed({required this.message});
  @override
  List<Object> get props => [message];
}
