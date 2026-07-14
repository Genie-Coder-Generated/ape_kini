import 'package:data_parser/extensions/json_parsers/stream_extensions.dart';
import 'package:firestore_db_impl/data/enums/query_type.dart';
import 'package:firestore_db_impl/data/modlels/query_parameter.dart';
import 'package:firestore_db_impl/firestore_db_impl.dart';
import 'package:flutter/foundation.dart';
import 'package:salary/constants/salary_fire_store_path_const.dart';
import 'i_data_sources/i_salary_service_fire_store_data_source.dart';

import '../../../domain/entities/salary_entity.dart';
import '../../models/salary_model.dart';

class SalaryServiceFireStoreDataSourceImpl
    implements ISalaryServiceFireStoreDataSource {
  SalaryServiceFireStoreDataSourceImpl({required this.iFireStoreDbCrudService});

  final IFireStoreDbCrudService iFireStoreDbCrudService;

  @override
  Future<String?> saveSalary({
    required SalaryModel salary,
    required String shopId,
    required String staffId,
  }) async {
    try {
      final String collectionPath = SalaryFireStorePathConst.salaryCollection(
        shopId: shopId,
        staffId: staffId,
      );

      final String? salaryId = await iFireStoreDbCrudService.saveDocument(
        data: salary.toJson(),
        collectionPath: collectionPath,
        successTxt: 'Salary Saved Successfully',
      );
      debugPrint(
          'SalaryServiceFireStoreDataSourceImpl | saveSalary | salaryId: $salaryId');

      if (salaryId != null) {
        iFireStoreDbCrudService.updateDocument(
          data: SalaryModel(id: salaryId).toJson(),
          collectionPath: collectionPath,
          id: salaryId,
        );
        return salaryId;
      }
      return null;
    } catch (e) {
      debugPrint(
          'SalaryServiceFireStoreDataSourceImpl | saveSalary | Error saving Salary: $e');
      return null;
    }
  }

  @override
  Future<bool> updateSalary({
    required SalaryModel salary,
    required String shopId,
    required String staffId,
  }) async {
    try {
      final String? salaryId = salary.id;

      if (salaryId != null) {
        final String collectionPath = SalaryFireStorePathConst.salaryCollection(
          shopId: shopId,
          staffId: staffId,
        );

        return await iFireStoreDbCrudService.updateDocument(
          data: salary.toJson(),
          collectionPath: collectionPath,
          id: salaryId,
          successTxt: 'Salary updated successfully',
        );
      }
      return false;
    } catch (e) {
      debugPrint(
          'SalaryServiceFireStoreDataSourceImpl | updateSalary | Error updating Salary: $e');
      return false;
    }
  }

  @override
  Future<bool> deleteSalary({
    required String salaryId,
    required String shopId,
    required String staffId,
  }) async {
    try {
      final String collectionPath = SalaryFireStorePathConst.salaryCollection(
        shopId: shopId,
        staffId: staffId,
      );

      return await iFireStoreDbCrudService.removeDocument(
        collectionPath: collectionPath,
        id: salaryId,
        successTxt: 'Salary deleted successfully',
      );
    } catch (e) {
      debugPrint(
          'SalaryServiceFireStoreDataSourceImpl | deleteSalary | Error deleting Salary: $e');
      return false;
    }
  }

  @override
  Future<SalaryEntity?> getSalary({
    required String salaryId,
    required String shopId,
    required String staffId,
  }) async {
    try {
      final String collectionPath = SalaryFireStorePathConst.salaryById(
        salaryId: salaryId,
        shopId: shopId,
        staffId: staffId,
      );

      final Map<String, dynamic>? json = await iFireStoreDbCrudService
          .getDocumentById(collectionPath: collectionPath, id: salaryId);

      return json != null ? SalaryModel.fromJson(json) : null;
    } catch (e) {
      debugPrint(
          'SalaryServiceFireStoreDataSourceImpl | getSalary | error: $e');
      return null;
    }
  }

  @override
  Future<List<SalaryEntity>?> getAllSalaries({
    required String shopId,
    required String staffId,
  }) async {
    try {
      final String collectionPath = SalaryFireStorePathConst.salaryCollection(
        shopId: shopId,
        staffId: staffId,
      );

      List<QueryParameter> queryParameters = getQueryParameters();

      final List<Map<String, dynamic>?>? documentList =
          await iFireStoreDbCrudService.getAllDocuments(
              collectionPath: collectionPath, queryParameters: queryParameters);

      debugPrint(
          'SalaryServiceFireStoreDataSourceImpl | getAllSalaries | documentList Type: ${documentList.runtimeType} documentList all salaries: ${documentList.toString()} ');

      // parse data
      if (documentList != null) {
        final List<SalaryEntity> salaries = documentList
            .map((data) => data == null ? null : SalaryEntity.fromJson(data))
            .whereType<SalaryEntity>()
            .toList();

        debugPrint(
            'SalaryServiceFireStoreDataSourceImpl | getAllSalaries | all salaries: $salaries.toList().toString()} ');

        return salaries;
      }

      return [];
    } catch (e) {
      debugPrint(
          'SalaryServiceFireStoreDataSourceImpl | getAllSalaries | Error getting all salaries: $e');
      return null;
    }
  }

// ----- Set FireStore Query Condition --------
  List<QueryParameter> getQueryParameters() => [
        QueryParameter(
          type: QueryType.orderBy,
          field: 'paidAt',
          value: true,
        ),
        QueryParameter(
          type: QueryType.limit,
          field: 'limit',
          value: 20,
        ),
      ];
}
