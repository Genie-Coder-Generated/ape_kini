import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:customer/applications/data/models/customer_delete_data.dart';
import 'package:customer/domain/repositories/i_repositories/i_customer_repository.dart';

class DeleteCustomer implements IEitherUseCase<bool, CustomerDeleteData> {
  final ICustomerRepository _iCustomerRepository;

  DeleteCustomer(this._iCustomerRepository);

  @override
  Future<Either<IFailure, bool>> call(CustomerDeleteData params) async =>
      _iCustomerRepository.deleteCustomer(params);
}
