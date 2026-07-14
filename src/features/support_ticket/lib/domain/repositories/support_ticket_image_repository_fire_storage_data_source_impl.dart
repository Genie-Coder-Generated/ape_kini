import 'package:cross_file/cross_file.dart';

import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:flutter/foundation.dart';
import 'package:support_ticket/applications/data/models/support_ticket_image_data.dart';
import 'package:support_ticket/data/data_sources/fire_storage_data_sources/i_data_sources/i_support_ticket_image_service.dart';
import 'package:support_ticket/data/data_sources/fire_store_data_sources/i_data_sources/i_support_ticket_service_fire_store_data_source.dart';
import 'package:support_ticket/data/models/support_ticket_model.dart';
import 'package:support_ticket/domain/repositories/i_repositories/i_support_ticket_image_repository.dart';
import 'package:auth/auth.dart';

class SupportTicketImageRepositoryFireStorageDataSourceImpl
    extends ISupportTicketImageRepository {
  SupportTicketImageRepositoryFireStorageDataSourceImpl({
    required this.iSupportTicketImageService,
    required this.iSupportTicketServiceFireStoreDataSource,
    required this.iAuthStateServiceFirebaseAuthDataSource,
  });

  final ISupportTicketImageService iSupportTicketImageService;
  final ISupportTicketServiceFireStoreDataSource
      iSupportTicketServiceFireStoreDataSource;
  final IAuthStateServiceFirebaseAuthDataSource
      iAuthStateServiceFirebaseAuthDataSource;

  @override
  Future<Either<IFailure, String>> uploadSupportTicketImage(
      SupportTicketImageData supportTicketImageData) async {
    try {
      final String? userId =
          iAuthStateServiceFirebaseAuthDataSource.getCurrentAuthUser()?.uid;

      if (userId == null) {
        return const Left<AuthFailure, String>(
            AuthFailure(AuthFailureType.userNotFound));
      }

      final XFile pickedFile = supportTicketImageData.pickedFile;

      final String? supportTicketId = supportTicketImageData.supportTicketId;
      final void Function(double progress)? onProgress =
          supportTicketImageData.onProgress;

      debugPrint(
          'SupportTicketImageRepositoryFireStorageDataSourceImpl | uploadSupportTicketImage | supportTicketId:$supportTicketId');

      if (pickedFile == null) {
        return const Left<DbFailure, String>(
          DbFailure(DbFailureType.dataNotFound),
        );
      }

      String? imgUrl =
          await iSupportTicketImageService.uploadSupportTicketImage(
        pickedFile: pickedFile,
        fileName: supportTicketId,
        userId: userId,
        onProgress: onProgress,
      );
      if (imgUrl == null) {
        return const Left<FireStorageFailure, String>(
            FireStorageFailure(FireStorageFailureType.referenceNotFound));
      }

      SupportTicketModel supportTicketModel = SupportTicketModel(
        id: supportTicketId,
      );

      bool isUpdated =
          await iSupportTicketServiceFireStoreDataSource.updateSupportTicket(
        supportTicket: supportTicketModel,
        userId: userId,
      );

      return Right<IFailure, String>(imgUrl);
    } catch (e) {
      debugPrint(
          'SupportTicketImageRepositoryFireStorageDataSourceImpl | uploadFile | error: $e');
      return const Left<FireStorageFailure, String>(
          FireStorageFailure(FireStorageFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, bool>> deleteSupportTicketImage(String imgUrl) async {
    try {
      bool isDeleted = await iSupportTicketImageService
          .deleteSupportTicketImage(imgUrl: imgUrl);

      return Right<IFailure, bool>(isDeleted);
    } catch (e) {
      debugPrint(
          'SupportTicketImageRepositoryFireStorageDataSourceImpl | deleteFile | error: $e');
      return const Left<FireStorageFailure, bool>(
          FireStorageFailure(FireStorageFailureType.dataParsingFailure));
    }
  }
}
