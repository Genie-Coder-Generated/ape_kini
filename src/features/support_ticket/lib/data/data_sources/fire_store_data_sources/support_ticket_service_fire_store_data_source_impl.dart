import 'package:data_parser/extensions/json_parsers/stream_extensions.dart';
import 'package:firestore_db_impl/data/enums/query_type.dart';
import 'package:firestore_db_impl/data/modlels/query_parameter.dart';
import 'package:firestore_db_impl/firestore_db_impl.dart';
import 'package:flutter/foundation.dart';
import 'package:support_ticket/constants/support_ticket_fire_store_path_const.dart';
import 'i_data_sources/i_support_ticket_service_fire_store_data_source.dart';

import '../../../domain/entities/support_ticket_entity.dart';
import '../../models/support_ticket_model.dart';

class SupportTicketServiceFireStoreDataSourceImpl
    implements ISupportTicketServiceFireStoreDataSource {
  SupportTicketServiceFireStoreDataSourceImpl(
      {required this.iFireStoreDbCrudService});

  final IFireStoreDbCrudService iFireStoreDbCrudService;

  @override
  Future<String?> saveSupportTicket({
    required SupportTicketModel supportTicket,
    required String userId,
  }) async {
    try {
      final String collectionPath =
          SupportTicketFireStorePathConst.supportTicketCollection(
        userId: userId,
      );

      final String? supportTicketId =
          await iFireStoreDbCrudService.saveDocument(
        data: supportTicket.toJson(),
        collectionPath: collectionPath,
        successTxt: 'SupportTicket Saved Successfully',
      );
      debugPrint(
          'SupportTicketServiceFireStoreDataSourceImpl | saveSupportTicket | supportTicketId: $supportTicketId');

      if (supportTicketId != null) {
        iFireStoreDbCrudService.updateDocument(
          data: SupportTicketModel(id: supportTicketId).toJson(),
          collectionPath: collectionPath,
          id: supportTicketId,
        );
        return supportTicketId;
      }
      return null;
    } catch (e) {
      debugPrint(
          'SupportTicketServiceFireStoreDataSourceImpl | saveSupportTicket | Error saving SupportTicket: $e');
      return null;
    }
  }

  @override
  Future<bool> updateSupportTicket({
    required SupportTicketModel supportTicket,
    required String userId,
  }) async {
    try {
      final String? supportTicketId = supportTicket.id;

      if (supportTicketId != null) {
        final String collectionPath =
            SupportTicketFireStorePathConst.supportTicketCollection(
          userId: userId,
        );

        return await iFireStoreDbCrudService.updateDocument(
          data: supportTicket.toJson(),
          collectionPath: collectionPath,
          id: supportTicketId,
          successTxt: 'SupportTicket updated successfully',
        );
      }
      return false;
    } catch (e) {
      debugPrint(
          'SupportTicketServiceFireStoreDataSourceImpl | updateSupportTicket | Error updating SupportTicket: $e');
      return false;
    }
  }

  @override
  Future<bool> deleteSupportTicket({
    required String supportTicketId,
    required String userId,
  }) async {
    try {
      final String collectionPath =
          SupportTicketFireStorePathConst.supportTicketCollection(
        userId: userId,
      );

      return await iFireStoreDbCrudService.removeDocument(
        collectionPath: collectionPath,
        id: supportTicketId,
        successTxt: 'SupportTicket deleted successfully',
      );
    } catch (e) {
      debugPrint(
          'SupportTicketServiceFireStoreDataSourceImpl | deleteSupportTicket | Error deleting SupportTicket: $e');
      return false;
    }
  }

  @override
  Future<SupportTicketEntity?> getSupportTicket({
    required String supportTicketId,
    required String userId,
  }) async {
    try {
      final String collectionPath =
          SupportTicketFireStorePathConst.supportTicketById(
        supportTicketId: supportTicketId,
        userId: userId,
      );

      final Map<String, dynamic>? json = await iFireStoreDbCrudService
          .getDocumentById(collectionPath: collectionPath, id: supportTicketId);

      return json != null ? SupportTicketModel.fromJson(json) : null;
    } catch (e) {
      debugPrint(
          'SupportTicketServiceFireStoreDataSourceImpl | getSupportTicket | error: $e');
      return null;
    }
  }

  @override
  Stream<List<SupportTicketEntity>>? getStreamAllSupportTickets({
    required String userId,
  }) {
    try {
      final String collectionPath =
          SupportTicketFireStorePathConst.supportTicketCollection(
        userId: userId,
      );

      List<QueryParameter> queryParameters = getQueryParameters();

      return iFireStoreDbCrudService
          .getStreamAllDocuments(
            collectionPath: collectionPath,
            queryParameters: queryParameters,
          )
          .mapToNonNullableModelStream(
              (json) => SupportTicketModel.fromJson(json));
    } catch (e) {
      debugPrint(
          'SupportTicketServiceFireStoreDataSourceImpl | getStreamAllSupportTickets | error: $e');
      return null;
    }
  }

// ----- Set FireStore Query Condition --------
  List<QueryParameter> getQueryParameters() => [
        QueryParameter(
          type: QueryType.orderBy,
          field: 'resolvedAt',
          value: true,
        ),
        QueryParameter(
          type: QueryType.limit,
          field: 'limit',
          value: 20,
        ),
      ];
}
