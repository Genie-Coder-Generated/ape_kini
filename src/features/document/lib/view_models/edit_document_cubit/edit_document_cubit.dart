import 'package:document/data/enums/document_type.dart';

import 'package:document/data/enums/document_status.dart';

import 'package:flutter/material.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:navigation_without_context/navigation_without_context.dart';
import 'package:document/applications/data/builders/i_builder/i_document_data_builder.dart';
import 'package:document/applications/data/models/document_form_data.dart';
import 'package:document/applications/managers/document_data_manager.dart';
import 'package:document/applications/managers/document_form_manager.dart';

import 'package:document/applications/managers/document_image_state_manager.dart';

import 'package:reusable_editor/reusable_editor.dart';
import 'package:submission_state/submission_state.dart';
import 'package:document/document.dart';

part 'edit_document_state.dart';

class EditDocumentCubit extends Cubit<EditDocumentState> {
  EditDocumentCubit({
    required this.documentFormManager,
    required this.documentDataManager,
    required this.documentDataBuilder,
    required this.documentImageStateManager,
    required this.riderSelectionCubit,
  }) : super(const EditDocumentState());

  // ------- Field declarations -------
  final DocumentFormManager documentFormManager;
  final DocumentDataManager documentDataManager;
  final IDocumentDataBuilder documentDataBuilder;

  final DocumentImageStateManager documentImageStateManager;

  final RiderSelectionCubit riderSelectionCubit;

  ImageFieldCubit get documentImageFieldCubit =>
      documentFormManager.documentImageCubit;

  TextFieldCubit get documentNumberFieldCubit =>
      documentFormManager.documentNumberCubit;

  DateTimeCubit get expiryDateFieldCubit => documentFormManager.expiryDateCubit;

  DateTimeCubit get verifiedAtFieldCubit => documentFormManager.verifiedAtCubit;

  TextFieldCubit get verifiedByIdFieldCubit =>
      documentFormManager.verifiedByManager.idCubit;

  TextFieldCubit get verifiedByNameFieldCubit =>
      documentFormManager.verifiedByManager.nameCubit;

  EnumOptionCubit<DocumentType> get documentTypeNameFieldCubit =>
      documentFormManager.documentTypeManager.nameCubit;

  EnumOptionCubit<DocumentStatus> get statusNameFieldCubit =>
      documentFormManager.statusManager.nameCubit;

  TextFieldCubit get notesFieldCubit => documentFormManager.notesCubit;

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  void clear() {
    documentFormManager.clear();
    emit(const EditDocumentState());
  }

  void initialize(DocumentEntity? document) {
    final bool isUpdate = document?.id != null;
    final String? riderId = riderSelectionCubit.selectedRider?.id;

    emit(
      state.copyWith(
        isUpdate: isUpdate,
        documentId: document?.id,
        riderId: riderId,
      ),
    );

    if (!isUpdate || document == null) return;

    documentNumberFieldCubit.onChanged(document.documentNumber);

    verifiedByIdFieldCubit.onChanged(document.verifiedBy?.id);

    verifiedByNameFieldCubit.onChanged(document.verifiedBy?.name);

    notesFieldCubit.onChanged(document.notes);
  }

  // -------- Submit Document Edit Form -------------
  void submitDocumentForm({String? documentId}) {
    final isValidForm = (formKey.currentState?.validate() ?? false) &&
        documentFormManager.validate(isCreating: documentId == null);

    if (!isValidForm) {
      emit(state.copyWith(
          formStatus:
              const SubmissionFailed('Document Form validation failed')));
      return;
    }

    submit(documentId: documentId);
  }

  // ----- Save / Update the Document Entity -------
  Future<void> submit({String? documentId}) async {
    final DocumentFormData? documentFormData =
        _buildDocumentFormData(documentId: documentId);

    if (documentFormData == null) {
      emit(state.copyWith(
          formStatus: const SubmissionFailed('Invalid Document Form Data')));
      return;
    }

    emit(state.copyWith(formStatus: FormSubmitting()));

    try {
      if (documentId == null) {
        documentId = await documentDataManager.saveDocumentInfo(
            documentFormData: documentFormData);
      } else {
        await documentDataManager.updateDocumentInfo(
            documentFormData: documentFormData);
      }

      await documentImageStateManager.uploadImage(
        documentId: documentId,
        riderId: state.riderId,
        pickedFile: documentFormManager.documentImagePickedFile,
        cubit: documentImageFieldCubit,
      );

      emit(state.copyWith(formStatus: SubmissionSuccess()));

      //// back from the form screen
      // navigator.goBack();
    } catch (e) {
      emit(state.copyWith(formStatus: SubmissionFailed(e.toString())));
    }
  }

  DocumentFormData? _buildDocumentFormData({String? documentId}) {
    final DocumentEntity? documentEntity =
        documentFormManager.getDocumentEntity(
      documentId: documentId ?? state.documentId,
    );

    return documentDataBuilder.buildFormData(
      documentEntity: documentEntity,
      riderId: state.riderId,
    );
  }
}
