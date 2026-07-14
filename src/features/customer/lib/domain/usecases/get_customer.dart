import 'package:i_tdd/i_tdd.dart';
import 'package:exception_type/exception_type.dart';
import 'package:dartz/dartz.dart';
import 'package:customer/domain/entities/customer_entity.dart';
import 'package:customer/domain/repositories/i_repositories/i_customer_repository.dart';
import 'package:customer/applications/data/models/customer_query.dart';

class GetCustomer implements IEitherUseCase<CustomerEntity, CustomerQuery> {
  final ICustomerRepository _iCustomerRepository;

  GetCustomer(this._iCustomerRepository);

  @override
  Future<Either<IFailure, CustomerEntity>> call(CustomerQuery params) async =>
      _iCustomerRepository.getCustomer(params);
}
