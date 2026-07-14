import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import 'package:document/document.dart';
import 'package:document/applications/managers/document_data_manager.dart';
import 'package:document/domain/entities/document_entity.dart';
import 'package:document/applications/data/models/document_form_data.dart';

import 'package:rider/view_models/rider_selection_cubit/rider_selection_cubit.dart';

// Document save list item state
part 'save_document_list_state.dart';

// Start Document Save List Item Cubit from here
class SaveDocumentListCubit extends Cubit<SaveDocumentListState> {
  SaveDocumentListCubit({
    required this.documentDataManager,
    required this.riderSelectionCubit,
  }) : super(SaveDocumentListInitial());

  final RiderSelectionCubit riderSelectionCubit;

  final DocumentDataManager documentDataManager;

  Future<void> saveDocuments({required List<DocumentEntity> documents}) async {
    emit(DocumentListSaving());

    final String? riderId = riderSelectionCubit.selectedRider?.id;

    if (riderId == null || riderId.isEmpty) {
      emit(DocumentSubmissionFailed(message: 'Selection Data not Found'));
      return;
    }

    for (var documentEntity in documents) {
      emit(DocumentSaving());

      final DocumentFormData documentFormData = DocumentFormData(
        documentEntity: documentEntity,
        riderId: riderId,
      );

      documentDataManager.saveDocumentInfo(documentFormData: documentFormData);
    }

    emit(DocumentListSaved());
  }
}
