import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:customer/applications/data/models/customer_image_data.dart';

import '../repositories/i_repositories/i_customer_image_repository.dart';

class UploadCustomerImage extends IEitherUseCase<String, CustomerImageData> {
  final ICustomerImageRepository _iCustomerImageRepository;

  UploadCustomerImage(this._iCustomerImageRepository);

  @override
  Future<Either<IFailure, String>> call(CustomerImageData params) async =>
      _iCustomerImageRepository.uploadCustomerImage(params);
}
