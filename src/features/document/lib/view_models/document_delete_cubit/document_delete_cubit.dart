import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:document/document.dart';
import 'package:document/applications/data/models/document_delete_data.dart';
import 'package:document/applications/managers/document_data_manager.dart';
import 'package:document/applications/data/builders/i_builder/i_document_data_builder.dart';
import 'package:document/applications/managers/document_form_manager.dart';
import 'package:document/domain/entities/document_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:submission_state/submission_state.dart';
import 'package:flutter/foundation.dart';

import 'package:document/applications/managers/document_image_state_manager.dart';

part 'document_delete_state.dart';

class DocumentDeleteCubit extends Cubit<DocumentDeleteState> {
  DocumentDeleteCubit({
    required this.documentFormManager,
    required this.documentDataBuilder,
    required this.documentDataManager,
    required this.documentImageStateManager,
    required this.riderSelectionCubit,
  }) : super(const DocumentDeleteState());

  final DocumentFormManager documentFormManager;
  final DocumentDataManager documentDataManager;
  final IDocumentDataBuilder documentDataBuilder;

  final DocumentImageStateManager documentImageStateManager;

  final RiderSelectionCubit riderSelectionCubit;

  ImageFieldCubit get documentImageFieldCubit =>
      documentFormManager.documentImageCubit;

  /// Entrypoint 1: Form-Based Deletion (Uses active form manager cubit instances)
  Future<void> deleteDocumentFromForm({
    required String documentId,
  }) async {
    await deleteDocument(
      documentId: documentId,
      documentImage: documentImageFieldCubit.state.imageUrl,
      documentImageCubit: documentImageFieldCubit,
    );
  }

  /// Entrypoint 2: Direct List-Item Deletion (Passes entity down directly from UI row item context)
  Future<void> deleteDocumentByEntity({
    required DocumentEntity documentEntity,
  }) async {
    await deleteDocument(
      documentId: documentEntity.id,
      documentImage: documentEntity.documentImage,
    );
  }

  /// 🔐 Core Private Worker Method (Handles actual deletion sequencing)
  Future<void> deleteDocument({
    required String? documentId,
    String? documentImage,
    ImageFieldCubit? documentImageCubit,
  }) async {
    final DocumentDeleteData? deleteData = _buildDocumentDeleteData(
      documentId: documentId,
    );

    if (deleteData == null) {
      emit(state.copyWith(
          formStatus:
              const SubmissionFailed('Missing required data identifiers.')));
      return;
    }

    emit(state.copyWith(formStatus: FormSubmitting()));

    try {
      await Future.wait([
        // 1. Erase Document document data
        documentDataManager.deleteDocumentInfo(
          documentDeleteData: deleteData,
        ),

        // 2. Clean up Document Images

        documentImageStateManager.deleteImage(
          imgUrl: documentImage,
          cubit: documentImageCubit,
        ),
      ]);

      emit(state.copyWith(formStatus: SubmissionSuccess()));
    } catch (e) {
      debugPrint('DocumentDeleteCubit | deleteDocument | error: $e');
      emit(state.copyWith(
          formStatus: const SubmissionFailed('Deletion failed.')));
    }
  }

  DocumentDeleteData? _buildDocumentDeleteData({
    required String? documentId,
  }) {
    final String? riderId = riderSelectionCubit.selectedRider?.id;

    return documentDataBuilder.buildDeleteData(
      documentId: documentId,
      riderId: riderId,
    );
  }
}
