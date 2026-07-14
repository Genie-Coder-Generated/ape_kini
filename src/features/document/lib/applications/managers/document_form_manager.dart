import 'package:document/data/enums/document_type.dart';

import 'package:document/data/enums/document_status.dart';

import 'package:document/domain/entities/document_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:flutter/foundation.dart';

import 'package:common/domain/entities/profile_entity.dart';

import 'package:cross_file/cross_file.dart';

class DocumentFormManager {
  DocumentFormManager({
    required this.documentImageFieldCubit,
    required this.documentNumberFieldCubit,
    required this.expiryDateFieldCubit,
    required this.verifiedAtFieldCubit,
    required this.documentTypeFieldCubit,
    required this.statusFieldCubit,
    required this.notesFieldCubit,
  });

  // ------- Declare Fields -------

  final ImageFieldCubit documentImageFieldCubit;

  final TextFieldCubit documentNumberFieldCubit;

  final DateTimeCubit expiryDateFieldCubit;

  final DateTimeCubit verifiedAtFieldCubit;

  final EnumOptionCubit<DocumentType> documentTypeFieldCubit;

  final EnumOptionCubit<DocumentStatus> statusFieldCubit;

  final TextFieldCubit notesFieldCubit;

  // ------- Getters -------

  ImageFieldCubit get documentImageCubit => documentImageFieldCubit;

  TextFieldCubit get documentNumberCubit => documentNumberFieldCubit;

  DateTimeCubit get expiryDateCubit => expiryDateFieldCubit;

  DateTimeCubit get verifiedAtCubit => verifiedAtFieldCubit;

  EnumOptionCubit<DocumentType> get documentTypeCubit => documentTypeFieldCubit;

  EnumOptionCubit<DocumentStatus> get statusCubit => statusFieldCubit;

  TextFieldCubit get notesCubit => notesFieldCubit;

  // ------- Value getters -------

  String? get documentImage => documentImageFieldCubit.state.imageUrl;
  XFile? get documentImagePickedFile =>
      documentImageFieldCubit.state.pickedFile;

  String? get documentNumber => documentNumberFieldCubit.state.value;

  DateTime? get expiryDate => expiryDateFieldCubit.state.value;

  DateTime? get verifiedAt => verifiedAtFieldCubit.state.value;

  DocumentType? get documentType =>
      documentTypeFieldCubit.state.selectedOption?.type;

  DocumentStatus? get status => statusFieldCubit.state.selectedOption?.type;

  String? get notes => notesFieldCubit.state.value;

  /// Validate fields
  /// isCreating = true → validate all fields
  /// isCreating = false → validate only dirty fields
  bool validate({required bool isCreating}) {
    final errors = [];

    return errors.every((error) => error == null || error == true);
  }

  // ------- Clear all -------
  void clear() {
    documentImageFieldCubit.clear();

    documentNumberFieldCubit.clear();

    expiryDateFieldCubit.clear();

    verifiedAtFieldCubit.clear();

    documentTypeFieldCubit.unSelectOption();

    statusFieldCubit.unSelectOption();

    notesFieldCubit.clear();

    debugPrint('DocumentFormManager | clear |'
        '\n documentImagePickedFile: ${documentImageFieldCubit.state.pickedFile?.path}'
        '\n documentNumber: ${documentNumberFieldCubit.state.value}'
        '\n expiryDate: ${expiryDateFieldCubit.state.value}'
        '\n verifiedAt: ${verifiedAtFieldCubit.state.value}'
        '\n documentType: ${documentTypeFieldCubit.state.selectedOption?.type?.name}'
        '\n status: ${statusFieldCubit.state.selectedOption?.type?.name}'
        '\n notes: ${notesFieldCubit.state.value}');
  }

  /// ------- Get DocumentEntity from form -------
  DocumentEntity? getDocumentEntity({
    String? documentId,
  }) {
    // Validation is only required if creating a new document
    final bool isCreating = documentId == null;

    if (!validate(isCreating: isCreating)) return null;

    return DocumentEntity(
      id: documentId,
      documentImage: documentImage,
      documentNumber: documentNumber,
      expiryDate: expiryDate,
      verifiedAt: verifiedAt,
      createdAt: isCreating ? DateTime.now() : null,
      documentType: documentType,
      status: status,
      notes: notes,
    );
  }
}
