import 'package:data_parser/extensions/json_parsers/stream_extensions.dart';
import 'package:firestore_db_impl/data/enums/query_type.dart';
import 'package:firestore_db_impl/data/modlels/query_parameter.dart';
import 'package:firestore_db_impl/firestore_db_impl.dart';
import 'package:flutter/foundation.dart';
import 'package:unit/constants/unit_fire_store_path_const.dart';
import 'i_data_sources/i_unit_service_fire_store_data_source.dart';

import '../../../domain/entities/unit_entity.dart';
import '../../models/unit_model.dart';

class UnitServiceFireStoreDataSourceImpl
    implements IUnitServiceFireStoreDataSource {
  UnitServiceFireStoreDataSourceImpl({required this.iFireStoreDbCrudService});

  final IFireStoreDbCrudService iFireStoreDbCrudService;

  @override
  Future<String?> saveUnit({
    required UnitModel unit,
    required String measurementId,
  }) async {
    try {
      final String collectionPath = UnitFireStorePathConst.unitCollection(
        measurementId: measurementId,
      );

      final String? unitId = await iFireStoreDbCrudService.saveDocument(
        data: unit.toJson(),
        collectionPath: collectionPath,
        successTxt: 'Unit Saved Successfully',
      );
      debugPrint(
          'UnitServiceFireStoreDataSourceImpl | saveUnit | unitId: $unitId');

      if (unitId != null) {
        iFireStoreDbCrudService.updateDocument(
          data: UnitModel(unitId: unitId).toJson(),
          collectionPath: collectionPath,
          id: unitId,
        );
        return unitId;
      }
      return null;
    } catch (e) {
      debugPrint(
          'UnitServiceFireStoreDataSourceImpl | saveUnit | Error saving Unit: $e');
      return null;
    }
  }

  @override
  Future<bool> updateUnit({
    required UnitModel unit,
    required String measurementId,
  }) async {
    try {
      final String? unitId = unit.unitId;

      if (unitId != null) {
        final String collectionPath = UnitFireStorePathConst.unitCollection(
          measurementId: measurementId,
        );

        return await iFireStoreDbCrudService.updateDocument(
          data: unit.toJson(),
          collectionPath: collectionPath,
          id: unitId,
          successTxt: 'Unit updated successfully',
        );
      }
      return false;
    } catch (e) {
      debugPrint(
          'UnitServiceFireStoreDataSourceImpl | updateUnit | Error updating Unit: $e');
      return false;
    }
  }

  @override
  Future<bool> deleteUnit({
    required String unitId,
    required String measurementId,
  }) async {
    try {
      final String collectionPath = UnitFireStorePathConst.unitCollection(
        measurementId: measurementId,
      );

      return await iFireStoreDbCrudService.removeDocument(
        collectionPath: collectionPath,
        id: unitId,
        successTxt: 'Unit deleted successfully',
      );
    } catch (e) {
      debugPrint(
          'UnitServiceFireStoreDataSourceImpl | deleteUnit | Error deleting Unit: $e');
      return false;
    }
  }

  @override
  Future<UnitEntity?> getUnit({
    required String unitId,
    required String measurementId,
  }) async {
    try {
      final String collectionPath = UnitFireStorePathConst.unitById(
        unitId: unitId,
        measurementId: measurementId,
      );

      final Map<String, dynamic>? json = await iFireStoreDbCrudService
          .getDocumentById(collectionPath: collectionPath, id: unitId);

      return json != null ? UnitModel.fromJson(json) : null;
    } catch (e) {
      debugPrint('UnitServiceFireStoreDataSourceImpl | getUnit | error: $e');
      return null;
    }
  }

  @override
  Future<List<UnitEntity>?> getAllUnits({
    required String measurementId,
  }) async {
    try {
      final String collectionPath = UnitFireStorePathConst.unitCollection(
        measurementId: measurementId,
      );

      List<QueryParameter> queryParameters = getQueryParameters();

      final List<Map<String, dynamic>?>? documentList =
          await iFireStoreDbCrudService.getAllDocuments(
              collectionPath: collectionPath, queryParameters: queryParameters);

      debugPrint(
          'UnitServiceFireStoreDataSourceImpl | getAllUnits | documentList Type: ${documentList.runtimeType} documentList all units: ${documentList.toString()} ');

      // parse data
      if (documentList != null) {
        final List<UnitEntity> units = documentList
            .map((data) => data == null ? null : UnitEntity.fromJson(data))
            .whereType<UnitEntity>()
            .toList();

        debugPrint(
            'UnitServiceFireStoreDataSourceImpl | getAllUnits | all units: $units.toList().toString()} ');

        return units;
      }

      return [];
    } catch (e) {
      debugPrint(
          'UnitServiceFireStoreDataSourceImpl | getAllUnits | Error getting all units: $e');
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
