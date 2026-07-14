import 'package:customer/applications/data/models/customer_delete_data.dart';
import 'package:customer/applications/data/models/customer_form_data.dart';
import 'package:customer/constants/customer_txt_const.dart';
import 'package:customer/domain/usecases/delete_customer.dart';
import 'package:customer/domain/usecases/save_customer.dart';
import 'package:customer/domain/usecases/update_customer.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:dartz/dartz.dart';

class CustomerDataManager {
  final SaveCustomer saveCustomer;
  final UpdateCustomer updateCustomer;
  final DeleteCustomer deleteCustomer;

  CustomerDataManager({
    required this.saveCustomer,
    required this.updateCustomer,
    required this.deleteCustomer,
  });

  Future<String?> saveCustomerInfo({
    required CustomerFormData customerFormData,
  }) async {
    final Either<IFailure, String> eitherResponse = await saveCustomer(
      customerFormData,
    );

    return eitherResponse.handleReport(
      successMsg: CustomerTxtConst.customerSavedSuccessfully,
    );
  }

  Future<void> updateCustomerInfo({
    required CustomerFormData customerFormData,
  }) async {
    final Either<IFailure, bool> eitherResponse = await updateCustomer(
      customerFormData,
    );

    eitherResponse.handleReport(
      successMsg: CustomerTxtConst.customerUpdatedSuccessfully,
    );
  }

  Future<void> deleteCustomerInfo({
    required CustomerDeleteData customerDeleteData,
  }) async {
    final Either<IFailure, bool> eitherResponse = await deleteCustomer(
      customerDeleteData,
    );

    eitherResponse.handleReport(
      successMsg: CustomerTxtConst.customerDeletedSuccessfully,
    );
  }
}
