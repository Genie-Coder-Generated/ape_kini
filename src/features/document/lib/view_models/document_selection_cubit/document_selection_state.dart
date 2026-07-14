part of 'document_selection_cubit.dart';

abstract class DocumentSelectionState extends Equatable {
  const DocumentSelectionState();
}

class DocumentSelectInitial extends DocumentSelectionState {
  @override
  List<Object> get props => [];
}

class DocumentSelected extends DocumentSelectionState {
  final DocumentEntity documentEntity;

  const DocumentSelected(this.documentEntity);

  @override
  List<Object> get props => [documentEntity];
}

class DocumentUnSelect extends DocumentSelectionState {
  @override
  List<Object> get props => [];
}
