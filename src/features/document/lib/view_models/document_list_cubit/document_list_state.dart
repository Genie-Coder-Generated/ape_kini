part of 'document_list_cubit.dart';

abstract class DocumentListState extends Equatable {
  const DocumentListState();
}

class DocumentListInitial extends DocumentListState {
  @override
  List<Object> get props => [];
}

class DocumentListLoading extends DocumentListState {
  @override
  List<Object?> get props => [];
}

class DocumentListEmpty extends DocumentListState {
  @override
  List<Object> get props => [];
}

class DocumentListLoaded extends DocumentListState {
  final List<DocumentEntity> documentList;

  const DocumentListLoaded({required this.documentList});

  @override
  List<Object> get props => [documentList];
}

class DocumentListLoadingFailed extends DocumentListState {
  final String message;

  const DocumentListLoadingFailed({required this.message});

  @override
  List<Object> get props => [message];
}
