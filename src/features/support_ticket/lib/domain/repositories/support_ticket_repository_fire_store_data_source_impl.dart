import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:flutter/foundation.dart';
import 'package:support_ticket/applications/data/models/support_ticket_form_data.dart';
import 'package:support_ticket/applications/data/models/support_ticket_delete_data.dart';
import 'package:support_ticket/applications/data/models/support_ticket_list_query.dart';
import 'package:support_ticket/applications/data/models/support_ticket_query.dart';
import 'package:support_ticket/data/data_sources/fire_store_data_sources/i_data_sources/i_support_ticket_service_fire_store_data_source.dart';

import '../../data/models/support_ticket_model.dart';
import '../entities/support_ticket_entity.dart';
import 'i_repositories/i_support_ticket_repository.dart';

import 'package:auth/auth.dart';

class SupportTicketRepositoryFireStoreDataSourceImpl
    implements ISupportTicketRepository {
  SupportTicketRepositoryFireStoreDataSourceImpl(
      {required this.iAuthStateServiceFirebaseAuthDataSource,
      required this.iSupportTicketServiceFireStoreDataSource});

  final ISupportTicketServiceFireStoreDataSource
      iSupportTicketServiceFireStoreDataSource;
  final IAuthStateServiceFirebaseAuthDataSource
      iAuthStateServiceFirebaseAuthDataSource;

  @override
  Future<Either<IFailure, String>> saveSupportTicket(
      SupportTicketFormData supportTicketFormData) async {
    try {
      final String? userId =
          iAuthStateServiceFirebaseAuthDataSource.getCurrentAuthUser()?.uid;

      if (userId == null) {
        return const Left<AuthFailure, String>(
            AuthFailure(AuthFailureType.userNotFound));
      }

      SupportTicketEntity supportTicketEntity =
          supportTicketFormData.supportTicketEntity;
      final SupportTicketModel supportTicketModel =
          SupportTicketModel.fromJson(supportTicketEntity.toJson());

      final String? supportTicketId =
          await iSupportTicketServiceFireStoreDataSource.saveSupportTicket(
        supportTicket: supportTicketModel,
        userId: userId,
      );

      if (supportTicketId == null) {
        return const Left<DbFailure, String>(
            DbFailure(DbFailureType.permissionDenied));
      }

      return Right<IFailure, String>(supportTicketId);
    } catch (e) {
      debugPrint(
          'SupportTicketRepositoryFireStoreDataSourceImpl | saveSupportTicket | error: $e');
      return const Left<DbFailure, String>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, bool>> updateSupportTicket(
      SupportTicketFormData supportTicketFormData) async {
    try {
      final String? userId =
          iAuthStateServiceFirebaseAuthDataSource.getCurrentAuthUser()?.uid;

      if (userId == null) {
        return const Left<AuthFailure, bool>(
            AuthFailure(AuthFailureType.userNotFound));
      }

      SupportTicketEntity supportTicketEntity =
          supportTicketFormData.supportTicketEntity;
      final SupportTicketModel supportTicketModel =
          SupportTicketModel.fromJson(supportTicketEntity.toJson());

      bool isUpdated =
          await iSupportTicketServiceFireStoreDataSource.updateSupportTicket(
        supportTicket: supportTicketModel,
        userId: userId,
      );
      return Right<IFailure, bool>(isUpdated);
    } catch (e) {
      debugPrint(
          'SupportTicketRepositoryFireStoreDataSourceImpl | updateSupportTicket | error: $e');
      return const Left<DbFailure, bool>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, bool>> deleteSupportTicket(
      SupportTicketDeleteData supportTicketDeleteData) async {
    try {
      final String? userId =
          iAuthStateServiceFirebaseAuthDataSource.getCurrentAuthUser()?.uid;

      if (userId == null) {
        return const Left<AuthFailure, bool>(
            AuthFailure(AuthFailureType.userNotFound));
      }

      String supportTicketId = supportTicketDeleteData.supportTicketId;

      bool hasDeleted =
          await iSupportTicketServiceFireStoreDataSource.deleteSupportTicket(
        supportTicketId: supportTicketId,
        userId: userId,
      );
      return Right<IFailure, bool>(hasDeleted);
    } catch (e) {
      debugPrint(
          'SupportTicketRepositoryFireStoreDataSourceImpl | deleteSupportTicket | error: $e');
      return const Left<DbFailure, bool>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, SupportTicketEntity>> getSupportTicket(
      SupportTicketQuery supportTicketQuery) async {
    try {
      final String? supportTicketId = supportTicketQuery.supportTicketId;

      final String? userId =
          iAuthStateServiceFirebaseAuthDataSource.getCurrentAuthUser()?.uid;

      if (supportTicketId == null || userId == null) {
        return const Left<FireStoreDbFailure, SupportTicketEntity>(
            FireStoreDbFailure(FireStoreDbFailureType.noReferenceFound));
      }
      final SupportTicketEntity? supportTicket =
          await iSupportTicketServiceFireStoreDataSource.getSupportTicket(
        supportTicketId: supportTicketId,
        userId: userId,
      );

      if (supportTicket == null) {
        return const Left<DbFailure, SupportTicketEntity>(
            DbFailure(DbFailureType.dataNotFound));
      }
      return Right<IFailure, SupportTicketEntity>(supportTicket);
    } catch (e) {
      debugPrint(
          'SupportTicketRepositoryFireStoreDataSourceImpl | getSupportTicket | error: $e');
      return const Left<DbFailure, SupportTicketEntity>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Option<Stream<List<SupportTicketEntity>>> getStreamAllSupportTickets(
      SupportTicketListQuery supportTicketListQuery) {
    try {
      final String? userId =
          iAuthStateServiceFirebaseAuthDataSource.getCurrentAuthUser()?.uid;

      if (userId == null) {
        return none();
      }

      return optionOf<Stream<List<SupportTicketEntity>>>(
          iSupportTicketServiceFireStoreDataSource.getStreamAllSupportTickets(
        userId: userId,
      ));
    } catch (e) {
      debugPrint(
          'SupportTicketRepositoryFireStoreDataSourceImpl | getStreamAllSupportTickets | error: $e');
      return none();
    }
  }
}
