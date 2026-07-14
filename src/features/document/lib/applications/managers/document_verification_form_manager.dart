import 'package:document/domain/entities/document_verification_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:flutter/foundation.dart';

import 'package:common/domain/entities/profile_entity.dart';

class DocumentVerificationFormManager {
  DocumentVerificationFormManager({
    required this.verifiedAtFieldCubit,
    required this.notesFieldCubit,
  });

  // ------- Declare Fields -------

  final DateTimeCubit verifiedAtFieldCubit;

  final TextFieldCubit notesFieldCubit;

  // ------- Getters -------

  DateTimeCubit get verifiedAtCubit => verifiedAtFieldCubit;

  TextFieldCubit get notesCubit => notesFieldCubit;

  // ------- Value getters -------

  DateTime? get verifiedAt => verifiedAtFieldCubit.state.value;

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
    verifiedAtFieldCubit.clear();

    notesFieldCubit.clear();

    debugPrint('DocumentVerificationFormManager | clear |'
        '\n verifiedAt: ${verifiedAtFieldCubit.state.value}'
        '\n notes: ${notesFieldCubit.state.value}');
  }

  /// ------- Get DocumentVerificationEntity from form -------
  DocumentVerificationEntity? getDocumentVerificationEntity({
    String? documentId,
  }) {
    // Validation is only required if creating a new document
    final bool isCreating = documentId == null;

    if (!validate(isCreating: isCreating)) return null;

    return DocumentVerificationEntity(
      verifiedAt: verifiedAt,
      notes: notes,
    );
  }
}
