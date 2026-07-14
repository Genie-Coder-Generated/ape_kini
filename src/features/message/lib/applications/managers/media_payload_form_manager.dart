import 'package:message/domain/entities/media_payload_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:flutter/foundation.dart';

import 'package:data_parser/data_parser.dart';

import 'package:cross_file/cross_file.dart';

class MediaPayloadFormManager {
  MediaPayloadFormManager({
    required this.urlFieldCubit,
    required this.fileSizeFieldCubit,
    required this.fileNameFieldCubit,
    required this.mimeTypeFieldCubit,
  });

  // ------- Declare Fields -------

  final ImageFieldCubit urlFieldCubit;

  final TextFieldCubit fileSizeFieldCubit;

  final TextFieldCubit fileNameFieldCubit;

  final TextFieldCubit mimeTypeFieldCubit;

  // ------- Getters -------

  ImageFieldCubit get urlCubit => urlFieldCubit;

  TextFieldCubit get fileSizeCubit => fileSizeFieldCubit;

  TextFieldCubit get fileNameCubit => fileNameFieldCubit;

  TextFieldCubit get mimeTypeCubit => mimeTypeFieldCubit;

  // ------- Value getters -------

  String? get url => urlFieldCubit.state.imageUrl;
  XFile? get urlPickedFile => urlFieldCubit.state.pickedFile;

  int? get fileSize => fileSizeFieldCubit.state.value?.toInt();

  String? get fileName => fileNameFieldCubit.state.value;

  String? get mimeType => mimeTypeFieldCubit.state.value;

  /// Validate fields
  /// isCreating = true → validate all fields
  /// isCreating = false → validate only dirty fields
  bool validate({required bool isCreating}) {
    final errors = [];

    return errors.every((error) => error == null || error == true);
  }

  // ------- Clear all -------
  void clear() {
    urlFieldCubit.clear();

    fileSizeFieldCubit.clear();

    fileNameFieldCubit.clear();

    mimeTypeFieldCubit.clear();

    debugPrint('MediaPayloadFormManager | clear |'
        '\n urlPickedFile: ${urlFieldCubit.state.pickedFile?.path}'
        '\n fileSize: ${fileSizeFieldCubit.state.value}'
        '\n fileName: ${fileNameFieldCubit.state.value}'
        '\n mimeType: ${mimeTypeFieldCubit.state.value}');
  }

  /// ------- Get MediaPayloadEntity from form -------
  MediaPayloadEntity? getMediaPayloadEntity({
    String? messageId,
  }) {
    // Validation is only required if creating a new message
    final bool isCreating = messageId == null;

    if (!validate(isCreating: isCreating)) return null;

    return MediaPayloadEntity(
      url: url,
      fileSize: fileSize,
    );
  }
}
