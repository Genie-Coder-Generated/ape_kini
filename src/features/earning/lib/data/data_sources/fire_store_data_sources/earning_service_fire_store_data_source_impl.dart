import 'package:data_parser/extensions/json_parsers/stream_extensions.dart';
import 'package:firestore_db_impl/data/enums/query_type.dart';
import 'package:firestore_db_impl/data/modlels/query_parameter.dart';
import 'package:firestore_db_impl/firestore_db_impl.dart';
import 'package:flutter/foundation.dart';
import 'package:earning/constants/earning_fire_store_path_const.dart';
import 'i_data_sources/i_earning_service_fire_store_data_source.dart';

import '../../../domain/entities/earning_entity.dart';
import '../../models/earning_model.dart';

class EarningServiceFireStoreDataSourceImpl
    implements IEarningServiceFireStoreDataSource {
  EarningServiceFireStoreDataSourceImpl(
      {required this.iFireStoreDbCrudService});

  final IFireStoreDbCrudService iFireStoreDbCrudService;

  @override
  Future<String?> saveEarning({
    required EarningModel earning,
    required String riderId,
  }) async {
    try {
      final String collectionPath = EarningFireStorePathConst.earningCollection(
        riderId: riderId,
      );

      final String? earningId = await iFireStoreDbCrudService.saveDocument(
        data: earning.toJson(),
        collectionPath: collectionPath,
        successTxt: 'Earning Saved Successfully',
      );
      debugPrint(
          'EarningServiceFireStoreDataSourceImpl | saveEarning | earningId: $earningId');

      if (earningId != null) {
        iFireStoreDbCrudService.updateDocument(
          data: EarningModel(id: earningId).toJson(),
          collectionPath: collectionPath,
          id: earningId,
        );
        return earningId;
      }
      return null;
    } catch (e) {
      debugPrint(
          'EarningServiceFireStoreDataSourceImpl | saveEarning | Error saving Earning: $e');
      return null;
    }
  }

  @override
  Future<bool> updateEarning({
    required EarningModel earning,
    required String riderId,
  }) async {
    try {
      final String? earningId = earning.id;

      if (earningId != null) {
        final String collectionPath =
            EarningFireStorePathConst.earningCollection(
          riderId: riderId,
        );

        return await iFireStoreDbCrudService.updateDocument(
          data: earning.toJson(),
          collectionPath: collectionPath,
          id: earningId,
          successTxt: 'Earning updated successfully',
        );
      }
      return false;
    } catch (e) {
      debugPrint(
          'EarningServiceFireStoreDataSourceImpl | updateEarning | Error updating Earning: $e');
      return false;
    }
  }

  @override
  Future<bool> deleteEarning({
    required String earningId,
    required String riderId,
  }) async {
    try {
      final String collectionPath = EarningFireStorePathConst.earningCollection(
        riderId: riderId,
      );

      return await iFireStoreDbCrudService.removeDocument(
        collectionPath: collectionPath,
        id: earningId,
        successTxt: 'Earning deleted successfully',
      );
    } catch (e) {
      debugPrint(
          'EarningServiceFireStoreDataSourceImpl | deleteEarning | Error deleting Earning: $e');
      return false;
    }
  }

  @override
  Future<EarningEntity?> getEarning({
    required String earningId,
    required String riderId,
  }) async {
    try {
      final String collectionPath = EarningFireStorePathConst.earningById(
        earningId: earningId,
        riderId: riderId,
      );

      final Map<String, dynamic>? json = await iFireStoreDbCrudService
          .getDocumentById(collectionPath: collectionPath, id: earningId);

      return json != null ? EarningModel.fromJson(json) : null;
    } catch (e) {
      debugPrint(
          'EarningServiceFireStoreDataSourceImpl | getEarning | error: $e');
      return null;
    }
  }

  @override
  Stream<List<EarningEntity>>? getStreamAllEarnings({
    required String riderId,
  }) {
    try {
      final String collectionPath = EarningFireStorePathConst.earningCollection(
        riderId: riderId,
      );

      List<QueryParameter> queryParameters = getQueryParameters();

      return iFireStoreDbCrudService
          .getStreamAllDocuments(
            collectionPath: collectionPath,
            queryParameters: queryParameters,
          )
          .mapToNonNullableModelStream((json) => EarningModel.fromJson(json));
    } catch (e) {
      debugPrint(
          'EarningServiceFireStoreDataSourceImpl | getStreamAllEarnings | error: $e');
      return null;
    }
  }

// ----- Set FireStore Query Condition --------
  List<QueryParameter> getQueryParameters() => [
        QueryParameter(
          type: QueryType.orderBy,
          field: 'processedAt',
          value: true,
        ),
        QueryParameter(
          type: QueryType.limit,
          field: 'limit',
          value: 20,
        ),
      ];
}
