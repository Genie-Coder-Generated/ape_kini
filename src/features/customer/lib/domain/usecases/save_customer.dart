import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:customer/applications/data/models/customer_form_data.dart';
import 'package:customer/domain/repositories/i_repositories/i_customer_repository.dart';

class SaveCustomer implements IEitherUseCase<String, CustomerFormData> {
  final ICustomerRepository _iCustomerRepository;

  SaveCustomer(this._iCustomerRepository);

  @override
  Future<Either<IFailure, String>> call(CustomerFormData params) async =>
      _iCustomerRepository.saveCustomer(params);
}
