import 'package:data_parser/extensions/json_parsers/stream_extensions.dart';
import 'package:firestore_db_impl/data/enums/query_type.dart';
import 'package:firestore_db_impl/data/modlels/query_parameter.dart';
import 'package:firestore_db_impl/firestore_db_impl.dart';
import 'package:flutter/foundation.dart';
import 'package:rider/constants/rider_fire_store_path_const.dart';
import 'i_data_sources/i_rider_service_fire_store_data_source.dart';

import '../../../domain/entities/rider_entity.dart';
import '../../models/rider_model.dart';

class RiderServiceFireStoreDataSourceImpl
    implements IRiderServiceFireStoreDataSource {
  RiderServiceFireStoreDataSourceImpl({required this.iFireStoreDbCrudService});

  final IFireStoreDbCrudService iFireStoreDbCrudService;

  @override
  Future<String?> saveRider({
    required RiderModel rider,
  }) async {
    try {
      final String collectionPath = RiderFireStorePathConst.riderCollection;

      final String? riderId = await iFireStoreDbCrudService.saveDocument(
        data: rider.toJson(),
        collectionPath: collectionPath,
        successTxt: 'Rider Saved Successfully',
      );
      debugPrint(
          'RiderServiceFireStoreDataSourceImpl | saveRider | riderId: $riderId');

      if (riderId != null) {
        iFireStoreDbCrudService.updateDocument(
          data: RiderModel(id: riderId).toJson(),
          collectionPath: collectionPath,
          id: riderId,
        );
        return riderId;
      }
      return null;
    } catch (e) {
      debugPrint(
          'RiderServiceFireStoreDataSourceImpl | saveRider | Error saving Rider: $e');
      return null;
    }
  }

  @override
  Future<bool> updateRider({
    required RiderModel rider,
  }) async {
    try {
      final String? riderId = rider.id;

      if (riderId != null) {
        final String collectionPath = RiderFireStorePathConst.riderCollection;

        return await iFireStoreDbCrudService.updateDocument(
          data: rider.toJson(),
          collectionPath: collectionPath,
          id: riderId,
          successTxt: 'Rider updated successfully',
        );
      }
      return false;
    } catch (e) {
      debugPrint(
          'RiderServiceFireStoreDataSourceImpl | updateRider | Error updating Rider: $e');
      return false;
    }
  }

  @override
  Future<bool> deleteRider({
    required String riderId,
  }) async {
    try {
      final String collectionPath = RiderFireStorePathConst.riderCollection;

      return await iFireStoreDbCrudService.removeDocument(
        collectionPath: collectionPath,
        id: riderId,
        successTxt: 'Rider deleted successfully',
      );
    } catch (e) {
      debugPrint(
          'RiderServiceFireStoreDataSourceImpl | deleteRider | Error deleting Rider: $e');
      return false;
    }
  }

  @override
  Future<RiderEntity?> getRider({
    required String riderId,
  }) async {
    try {
      final String collectionPath = RiderFireStorePathConst.riderById(
        riderId: riderId,
      );

      final Map<String, dynamic>? json = await iFireStoreDbCrudService
          .getDocumentById(collectionPath: collectionPath, id: riderId);

      return json != null ? RiderModel.fromJson(json) : null;
    } catch (e) {
      debugPrint('RiderServiceFireStoreDataSourceImpl | getRider | error: $e');
      return null;
    }
  }

  @override
  Stream<List<RiderEntity>>? getStreamAllRiders() {
    try {
      final String collectionPath = RiderFireStorePathConst.riderCollection;

      List<QueryParameter> queryParameters = getQueryParameters();

      return iFireStoreDbCrudService
          .getStreamAllDocuments(
            collectionPath: collectionPath,
            queryParameters: queryParameters,
          )
          .mapToNonNullableModelStream((json) => RiderModel.fromJson(json));
    } catch (e) {
      debugPrint(
          'RiderServiceFireStoreDataSourceImpl | getStreamAllRiders | error: $e');
      return null;
    }
  }

// ----- Set FireStore Query Condition --------
  List<QueryParameter> getQueryParameters() => [
        QueryParameter(
          type: QueryType.orderBy,
          field: 'updatedAt',
          value: true,
        ),
        QueryParameter(
          type: QueryType.limit,
          field: 'limit',
          value: 20,
        ),
      ];
}
