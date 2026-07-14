import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:flutter/foundation.dart';
import 'package:customer/applications/data/models/customer_form_data.dart';
import 'package:customer/applications/data/models/customer_delete_data.dart';
import 'package:customer/applications/data/models/customer_list_query.dart';
import 'package:customer/applications/data/models/customer_query.dart';
import 'package:customer/data/data_sources/fire_store_data_sources/i_data_sources/i_customer_service_fire_store_data_source.dart';

import '../../data/models/customer_model.dart';
import '../entities/customer_entity.dart';
import 'i_repositories/i_customer_repository.dart';

class CustomerRepositoryFireStoreDataSourceImpl implements ICustomerRepository {
  CustomerRepositoryFireStoreDataSourceImpl(
      {required this.iCustomerServiceFireStoreDataSource});

  final ICustomerServiceFireStoreDataSource iCustomerServiceFireStoreDataSource;

  @override
  Future<Either<IFailure, String>> saveCustomer(
      CustomerFormData customerFormData) async {
    try {
      CustomerEntity customerEntity = customerFormData.customerEntity;
      final CustomerModel customerModel =
          CustomerModel.fromJson(customerEntity.toJson());

      final String shopId = customerFormData.shopId;

      final String? customerId =
          await iCustomerServiceFireStoreDataSource.saveCustomer(
        customer: customerModel,
        shopId: shopId,
      );

      if (customerId == null) {
        return const Left<DbFailure, String>(
            DbFailure(DbFailureType.permissionDenied));
      }

      return Right<IFailure, String>(customerId);
    } catch (e) {
      debugPrint(
          'CustomerRepositoryFireStoreDataSourceImpl | saveCustomer | error: $e');
      return const Left<DbFailure, String>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, bool>> updateCustomer(
      CustomerFormData customerFormData) async {
    try {
      CustomerEntity customerEntity = customerFormData.customerEntity;
      final CustomerModel customerModel =
          CustomerModel.fromJson(customerEntity.toJson());

      final String shopId = customerFormData.shopId;

      bool isUpdated = await iCustomerServiceFireStoreDataSource.updateCustomer(
        customer: customerModel,
        shopId: shopId,
      );
      return Right<IFailure, bool>(isUpdated);
    } catch (e) {
      debugPrint(
          'CustomerRepositoryFireStoreDataSourceImpl | updateCustomer | error: $e');
      return const Left<DbFailure, bool>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, bool>> deleteCustomer(
      CustomerDeleteData customerDeleteData) async {
    try {
      String customerId = customerDeleteData.customerId;

      String shopId = customerDeleteData.shopId;

      bool hasDeleted =
          await iCustomerServiceFireStoreDataSource.deleteCustomer(
        customerId: customerId,
        shopId: shopId,
      );
      return Right<IFailure, bool>(hasDeleted);
    } catch (e) {
      debugPrint(
          'CustomerRepositoryFireStoreDataSourceImpl | deleteCustomer | error: $e');
      return const Left<DbFailure, bool>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, CustomerEntity>> getCustomer(
      CustomerQuery customerQuery) async {
    try {
      final String? customerId = customerQuery.customerId;

      final String? shopId = customerQuery.shopId;

      if (customerId == null || shopId == null) {
        return const Left<FireStoreDbFailure, CustomerEntity>(
            FireStoreDbFailure(FireStoreDbFailureType.noReferenceFound));
      }
      final CustomerEntity? customer =
          await iCustomerServiceFireStoreDataSource.getCustomer(
        customerId: customerId,
        shopId: shopId,
      );

      if (customer == null) {
        return const Left<DbFailure, CustomerEntity>(
            DbFailure(DbFailureType.dataNotFound));
      }
      return Right<IFailure, CustomerEntity>(customer);
    } catch (e) {
      debugPrint(
          'CustomerRepositoryFireStoreDataSourceImpl | getCustomer | error: $e');
      return const Left<DbFailure, CustomerEntity>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Option<Stream<List<CustomerEntity>>> getStreamAllCustomers(
      CustomerListQuery customerListQuery) {
    try {
      final String? shopId = customerListQuery.shopId;

      if (shopId == null) {
        return none();
      }

      return optionOf<Stream<List<CustomerEntity>>>(
          iCustomerServiceFireStoreDataSource.getStreamAllCustomers(
        shopId: shopId,
      ));
    } catch (e) {
      debugPrint(
          'CustomerRepositoryFireStoreDataSourceImpl | getStreamAllCustomers | error: $e');
      return none();
    }
  }
}
