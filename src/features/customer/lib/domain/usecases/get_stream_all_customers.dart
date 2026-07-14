import 'package:dartz/dartz.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:customer/domain/entities/customer_entity.dart';
import 'package:customer/domain/repositories/i_repositories/i_customer_repository.dart';
import 'package:customer/applications/data/models/customer_list_query.dart';

class GetStreamAllCustomers
    implements IOptionStreamUseCase<List<CustomerEntity>, CustomerListQuery> {
  final ICustomerRepository _iCustomerRepository;

  GetStreamAllCustomers(this._iCustomerRepository);

  @override
  Option<Stream<List<CustomerEntity>>> call(CustomerListQuery params) =>
      _iCustomerRepository.getStreamAllCustomers(params);
}
