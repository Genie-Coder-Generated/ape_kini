import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:customer/domain/repositories/i_repositories/i_customer_image_repository.dart';

class DeleteCustomerImage extends IEitherUseCase<bool, String> {
  final ICustomerImageRepository _iCustomerImageRepository;

  DeleteCustomerImage(this._iCustomerImageRepository);

  @override
  Future<Either<IFailure, bool>> call(String params) async =>
      _iCustomerImageRepository.deleteCustomerImage(params);
}
