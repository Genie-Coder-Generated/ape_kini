import 'package:data_parser/extensions/json_parsers/stream_extensions.dart';
import 'package:firestore_db_impl/data/enums/query_type.dart';
import 'package:firestore_db_impl/data/modlels/query_parameter.dart';
import 'package:firestore_db_impl/firestore_db_impl.dart';
import 'package:flutter/foundation.dart';
import 'package:shift/constants/shift_fire_store_path_const.dart';
import 'i_data_sources/i_shift_service_fire_store_data_source.dart';

import '../../../domain/entities/shift_entity.dart';
import '../../models/shift_model.dart';

class ShiftServiceFireStoreDataSourceImpl
    implements IShiftServiceFireStoreDataSource {
  ShiftServiceFireStoreDataSourceImpl({required this.iFireStoreDbCrudService});

  final IFireStoreDbCrudService iFireStoreDbCrudService;

  @override
  Future<String?> saveShift({
    required ShiftModel shift,
    required String riderId,
  }) async {
    try {
      final String collectionPath = ShiftFireStorePathConst.shiftCollection(
        riderId: riderId,
      );

      final String? shiftId = await iFireStoreDbCrudService.saveDocument(
        data: shift.toJson(),
        collectionPath: collectionPath,
        successTxt: 'Shift Saved Successfully',
      );
      debugPrint(
          'ShiftServiceFireStoreDataSourceImpl | saveShift | shiftId: $shiftId');

      if (shiftId != null) {
        iFireStoreDbCrudService.updateDocument(
          data: ShiftModel(id: shiftId).toJson(),
          collectionPath: collectionPath,
          id: shiftId,
        );
        return shiftId;
      }
      return null;
    } catch (e) {
      debugPrint(
          'ShiftServiceFireStoreDataSourceImpl | saveShift | Error saving Shift: $e');
      return null;
    }
  }

  @override
  Future<bool> updateShift({
    required ShiftModel shift,
    required String riderId,
  }) async {
    try {
      final String? shiftId = shift.id;

      if (shiftId != null) {
        final String collectionPath = ShiftFireStorePathConst.shiftCollection(
          riderId: riderId,
        );

        return await iFireStoreDbCrudService.updateDocument(
          data: shift.toJson(),
          collectionPath: collectionPath,
          id: shiftId,
          successTxt: 'Shift updated successfully',
        );
      }
      return false;
    } catch (e) {
      debugPrint(
          'ShiftServiceFireStoreDataSourceImpl | updateShift | Error updating Shift: $e');
      return false;
    }
  }

  @override
  Future<bool> deleteShift({
    required String shiftId,
    required String riderId,
  }) async {
    try {
      final String collectionPath = ShiftFireStorePathConst.shiftCollection(
        riderId: riderId,
      );

      return await iFireStoreDbCrudService.removeDocument(
        collectionPath: collectionPath,
        id: shiftId,
        successTxt: 'Shift deleted successfully',
      );
    } catch (e) {
      debugPrint(
          'ShiftServiceFireStoreDataSourceImpl | deleteShift | Error deleting Shift: $e');
      return false;
    }
  }

  @override
  Future<ShiftEntity?> getShift({
    required String shiftId,
    required String riderId,
  }) async {
    try {
      final String collectionPath = ShiftFireStorePathConst.shiftById(
        shiftId: shiftId,
        riderId: riderId,
      );

      final Map<String, dynamic>? json = await iFireStoreDbCrudService
          .getDocumentById(collectionPath: collectionPath, id: shiftId);

      return json != null ? ShiftModel.fromJson(json) : null;
    } catch (e) {
      debugPrint('ShiftServiceFireStoreDataSourceImpl | getShift | error: $e');
      return null;
    }
  }

  @override
  Stream<List<ShiftEntity>>? getStreamAllShifts({
    required String riderId,
  }) {
    try {
      final String collectionPath = ShiftFireStorePathConst.shiftCollection(
        riderId: riderId,
      );

      List<QueryParameter> queryParameters = getQueryParameters();

      return iFireStoreDbCrudService
          .getStreamAllDocuments(
            collectionPath: collectionPath,
            queryParameters: queryParameters,
          )
          .mapToNonNullableModelStream((json) => ShiftModel.fromJson(json));
    } catch (e) {
      debugPrint(
          'ShiftServiceFireStoreDataSourceImpl | getStreamAllShifts | error: $e');
      return null;
    }
  }

// ----- Set FireStore Query Condition --------
  List<QueryParameter> getQueryParameters() => [
        QueryParameter(
          type: QueryType.orderBy,
          field: 'shiftDate',
          value: true,
        ),
        QueryParameter(
          type: QueryType.limit,
          field: 'limit',
          value: 20,
        ),
      ];
}
