import 'package:data_parser/extensions/json_parsers/stream_extensions.dart';
import 'package:firestore_db_impl/data/enums/query_type.dart';
import 'package:firestore_db_impl/data/modlels/query_parameter.dart';
import 'package:firestore_db_impl/firestore_db_impl.dart';
import 'package:flutter/foundation.dart';
import 'package:measurement/constants/measurement_fire_store_path_const.dart';
import 'i_data_sources/i_measurement_service_fire_store_data_source.dart';

import '../../../domain/entities/measurement_entity.dart';
import '../../models/measurement_model.dart';

class MeasurementServiceFireStoreDataSourceImpl
    implements IMeasurementServiceFireStoreDataSource {
  MeasurementServiceFireStoreDataSourceImpl(
      {required this.iFireStoreDbCrudService});

  final IFireStoreDbCrudService iFireStoreDbCrudService;

  @override
  Future<String?> saveMeasurement({
    required MeasurementModel measurement,
  }) async {
    try {
      final String collectionPath =
          MeasurementFireStorePathConst.measurementCollection;

      final String? measurementId = await iFireStoreDbCrudService.saveDocument(
        data: measurement.toJson(),
        collectionPath: collectionPath,
        successTxt: 'Measurement Saved Successfully',
      );
      debugPrint(
          'MeasurementServiceFireStoreDataSourceImpl | saveMeasurement | measurementId: $measurementId');

      if (measurementId != null) {
        iFireStoreDbCrudService.updateDocument(
          data: MeasurementModel(id: measurementId).toJson(),
          collectionPath: collectionPath,
          id: measurementId,
        );
        return measurementId;
      }
      return null;
    } catch (e) {
      debugPrint(
          'MeasurementServiceFireStoreDataSourceImpl | saveMeasurement | Error saving Measurement: $e');
      return null;
    }
  }

  @override
  Future<bool> updateMeasurement({
    required MeasurementModel measurement,
  }) async {
    try {
      final String? measurementId = measurement.id;

      if (measurementId != null) {
        final String collectionPath =
            MeasurementFireStorePathConst.measurementCollection;

        return await iFireStoreDbCrudService.updateDocument(
          data: measurement.toJson(),
          collectionPath: collectionPath,
          id: measurementId,
          successTxt: 'Measurement updated successfully',
        );
      }
      return false;
    } catch (e) {
      debugPrint(
          'MeasurementServiceFireStoreDataSourceImpl | updateMeasurement | Error updating Measurement: $e');
      return false;
    }
  }

  @override
  Future<bool> deleteMeasurement({
    required String measurementId,
  }) async {
    try {
      final String collectionPath =
          MeasurementFireStorePathConst.measurementCollection;

      return await iFireStoreDbCrudService.removeDocument(
        collectionPath: collectionPath,
        id: measurementId,
        successTxt: 'Measurement deleted successfully',
      );
    } catch (e) {
      debugPrint(
          'MeasurementServiceFireStoreDataSourceImpl | deleteMeasurement | Error deleting Measurement: $e');
      return false;
    }
  }

  @override
  Future<MeasurementEntity?> getMeasurement({
    required String measurementId,
  }) async {
    try {
      final String collectionPath =
          MeasurementFireStorePathConst.measurementById(
        measurementId: measurementId,
      );

      final Map<String, dynamic>? json = await iFireStoreDbCrudService
          .getDocumentById(collectionPath: collectionPath, id: measurementId);

      return json != null ? MeasurementModel.fromJson(json) : null;
    } catch (e) {
      debugPrint(
          'MeasurementServiceFireStoreDataSourceImpl | getMeasurement | error: $e');
      return null;
    }
  }

  @override
  Future<List<MeasurementEntity>?> getAllMeasurements() async {
    try {
      final String collectionPath =
          MeasurementFireStorePathConst.measurementCollection;

      List<QueryParameter> queryParameters = getQueryParameters();

      final List<Map<String, dynamic>?>? documentList =
          await iFireStoreDbCrudService.getAllDocuments(
              collectionPath: collectionPath, queryParameters: queryParameters);

      debugPrint(
          'MeasurementServiceFireStoreDataSourceImpl | getAllMeasurements | documentList Type: ${documentList.runtimeType} documentList all measurements: ${documentList.toString()} ');

      // parse data
      if (documentList != null) {
        final List<MeasurementEntity> measurements = documentList
            .map((data) =>
                data == null ? null : MeasurementEntity.fromJson(data))
            .whereType<MeasurementEntity>()
            .toList();

        debugPrint(
            'MeasurementServiceFireStoreDataSourceImpl | getAllMeasurements | all measurements: $measurements.toList().toString()} ');

        return measurements;
      }

      return [];
    } catch (e) {
      debugPrint(
          'MeasurementServiceFireStoreDataSourceImpl | getAllMeasurements | Error getting all measurements: $e');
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
