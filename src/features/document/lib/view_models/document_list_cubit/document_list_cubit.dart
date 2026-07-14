import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:document/domain/entities/document_entity.dart';
import 'package:document/applications/data/models/document_list_query.dart';
import 'package:document/document.dart';

// ----- Document List Cubit state ------
part 'document_list_state.dart';

// Document List Cubit
class DocumentListCubit extends Cubit<DocumentListState> {
  DocumentListCubit(
      {required this.riderSelectionCubit, required this.getStreamAllDocuments})
      : super(DocumentListInitial());

  final GetStreamAllDocuments getStreamAllDocuments;

  final RiderSelectionCubit riderSelectionCubit;

  // -------- Load Stream Document List --------
  void loadAllDocuments() {
    String? riderId = getRiderId();
    debugPrint('DocumentCubit | loadAllDocuments | ');
    getStreamAllDocuments.loadStreamData(
      params: DocumentListQuery(
        riderId: riderId,
      ),
      onLoading: () => emit(DocumentListLoading()),
      onEmpty: () => emit(DocumentListEmpty()),
      onSuccess: (documentList) =>
          emit(DocumentListLoaded(documentList: documentList)),
      onFailed: (message) => emit(DocumentListLoadingFailed(message: message)),
    );
  }

  // Uses Selection Cubit to get Selected ID

  String? getRiderId() {
    if (riderSelectionCubit.state is RiderSelected) {
      return (riderSelectionCubit.state as RiderSelected).riderEntity.id;
    }
    return null;
  }
}
