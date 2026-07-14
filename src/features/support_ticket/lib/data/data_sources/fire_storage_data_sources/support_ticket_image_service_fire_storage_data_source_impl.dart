import 'package:cross_file/cross_file.dart';

import 'package:fire_storage_impl/fire_storage_impl.dart';
import 'package:flutter/foundation.dart';
import 'package:support_ticket/constants/support_ticket_fire_storage_path_const.dart';
import 'package:support_ticket/constants/support_ticket_txt_const.dart';
import 'package:support_ticket/data/data_sources/fire_storage_data_sources/i_data_sources/i_support_ticket_image_service.dart';

class SupportTicketImageServiceFireStorageDataSourceImpl
    implements ISupportTicketImageService {
  SupportTicketImageServiceFireStorageDataSourceImpl(
      {required this.iFireStorageService});

  final IFireStorageService iFireStorageService;

  @override
  Future<String?> uploadSupportTicketImage({
    String? fileName,
    required String userId,
    required XFile pickedFile,
    ProgressCallback? onProgress,
  }) async {
    try {
      final String collectionPath =
          SupportTicketFireStoragePathConst.supportTicketCollection(
        userId: userId,
      );

      return await iFireStorageService.uploadFile(
        file: pickedFile,
        fileName: fileName,
        collectionPath: collectionPath,
        uploadingToastTxt: SupportTicketTxtConst.supportTicketImageUploading,
        onProgress: onProgress,
      );
    } catch (e) {
      debugPrint(
          'SupportTicketImageServiceFireStorageDataSourceImpl | uploadSupportTicketImage | Error: $e');
      return null;
    }
  }

  @override
  Future<bool> deleteSupportTicketImage({required String imgUrl}) async {
    try {
      return await iFireStorageService.deleteFile(
          fileUrl: imgUrl,
          successTxt: SupportTicketTxtConst.supportTicketDeletedSuccessfully);
    } catch (e) {
      debugPrint(
          'SupportTicketImageServiceFireStorageDataSourceImpl | deleteSupportTicketImage | Error: $e');
      return false;
    }
  }
}
