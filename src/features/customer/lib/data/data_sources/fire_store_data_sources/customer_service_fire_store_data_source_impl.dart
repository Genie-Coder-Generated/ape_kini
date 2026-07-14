import 'package:data_parser/extensions/json_parsers/stream_extensions.dart';
import 'package:firestore_db_impl/data/enums/query_type.dart';
import 'package:firestore_db_impl/data/modlels/query_parameter.dart';
import 'package:firestore_db_impl/firestore_db_impl.dart';
import 'package:flutter/foundation.dart';
import 'package:customer/constants/customer_fire_store_path_const.dart';
import 'i_data_sources/i_customer_service_fire_store_data_source.dart';

import '../../../domain/entities/customer_entity.dart';
import '../../models/customer_model.dart';

class CustomerServiceFireStoreDataSourceImpl
    implements ICustomerServiceFireStoreDataSource {
  CustomerServiceFireStoreDataSourceImpl(
      {required this.iFireStoreDbCrudService});

  final IFireStoreDbCrudService iFireStoreDbCrudService;

  @override
  Future<String?> saveCustomer({
    required CustomerModel customer,
    required String shopId,
  }) async {
    try {
      final String collectionPath =
          CustomerFireStorePathConst.customerCollection(
        shopId: shopId,
      );

      final String? customerId = await iFireStoreDbCrudService.saveDocument(
        data: customer.toJson(),
        collectionPath: collectionPath,
        successTxt: 'Customer Saved Successfully',
      );
      debugPrint(
          'CustomerServiceFireStoreDataSourceImpl | saveCustomer | customerId: $customerId');

      if (customerId != null) {
        iFireStoreDbCrudService.updateDocument(
          data: CustomerModel(id: customerId).toJson(),
          collectionPath: collectionPath,
          id: customerId,
        );
        return customerId;
      }
      return null;
    } catch (e) {
      debugPrint(
          'CustomerServiceFireStoreDataSourceImpl | saveCustomer | Error saving Customer: $e');
      return null;
    }
  }

  @override
  Future<bool> updateCustomer({
    required CustomerModel customer,
    required String shopId,
  }) async {
    try {
      final String? customerId = customer.id;

      if (customerId != null) {
        final String collectionPath =
            CustomerFireStorePathConst.customerCollection(
          shopId: shopId,
        );

        return await iFireStoreDbCrudService.updateDocument(
          data: customer.toJson(),
          collectionPath: collectionPath,
          id: customerId,
          successTxt: 'Customer updated successfully',
        );
      }
      return false;
    } catch (e) {
      debugPrint(
          'CustomerServiceFireStoreDataSourceImpl | updateCustomer | Error updating Customer: $e');
      return false;
    }
  }

  @override
  Future<bool> deleteCustomer({
    required String customerId,
    required String shopId,
  }) async {
    try {
      final String collectionPath =
          CustomerFireStorePathConst.customerCollection(
        shopId: shopId,
      );

      return await iFireStoreDbCrudService.removeDocument(
        collectionPath: collectionPath,
        id: customerId,
        successTxt: 'Customer deleted successfully',
      );
    } catch (e) {
      debugPrint(
          'CustomerServiceFireStoreDataSourceImpl | deleteCustomer | Error deleting Customer: $e');
      return false;
    }
  }

  @override
  Future<CustomerEntity?> getCustomer({
    required String customerId,
    required String shopId,
  }) async {
    try {
      final String collectionPath = CustomerFireStorePathConst.customerById(
        customerId: customerId,
        shopId: shopId,
      );

      final Map<String, dynamic>? json = await iFireStoreDbCrudService
          .getDocumentById(collectionPath: collectionPath, id: customerId);

      return json != null ? CustomerModel.fromJson(json) : null;
    } catch (e) {
      debugPrint(
          'CustomerServiceFireStoreDataSourceImpl | getCustomer | error: $e');
      return null;
    }
  }

  @override
  Stream<List<CustomerEntity>>? getStreamAllCustomers({
    required String shopId,
  }) {
    try {
      final String collectionPath =
          CustomerFireStorePathConst.customerCollection(
        shopId: shopId,
      );

      List<QueryParameter> queryParameters = getQueryParameters();

      return iFireStoreDbCrudService
          .getStreamAllDocuments(
            collectionPath: collectionPath,
            queryParameters: queryParameters,
          )
          .mapToNonNullableModelStream((json) => CustomerModel.fromJson(json));
    } catch (e) {
      debugPrint(
          'CustomerServiceFireStoreDataSourceImpl | getStreamAllCustomers | error: $e');
      return null;
    }
  }

// ----- Set FireStore Query Condition --------
  List<QueryParameter> getQueryParameters() => [
        QueryParameter(
          type: QueryType.orderBy,
          field: 'dateOfBirth',
          value: true,
        ),
        QueryParameter(
          type: QueryType.limit,
          field: 'limit',
          value: 20,
        ),
      ];
}
