import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:customer/applications/data/models/customer_form_data.dart';
import 'package:customer/applications/data/models/customer_delete_data.dart';
import 'package:customer/applications/data/models/customer_list_query.dart';
import 'package:customer/applications/data/models/customer_query.dart';

import '../../entities/customer_entity.dart';

abstract class ICustomerRepository {
  Future<Either<IFailure, String>> saveCustomer(
      CustomerFormData customerFormData);
  Future<Either<IFailure, bool>> updateCustomer(
      CustomerFormData customerFormData);
  Future<Either<IFailure, bool>> deleteCustomer(
      CustomerDeleteData customerDeleteData);
  Future<Either<IFailure, CustomerEntity>> getCustomer(
      CustomerQuery customerQuery);

  Option<Stream<List<CustomerEntity>>> getStreamAllCustomers(
      CustomerListQuery customerListQuery);
}
