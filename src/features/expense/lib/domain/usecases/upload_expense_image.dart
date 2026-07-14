import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:expense/applications/data/models/expense_image_data.dart';

import '../repositories/i_repositories/i_expense_image_repository.dart';

class UploadExpenseImage extends IEitherUseCase<String, ExpenseImageData> {
  final IExpenseImageRepository _iExpenseImageRepository;

  UploadExpenseImage(this._iExpenseImageRepository);

  @override
  Future<Either<IFailure, String>> call(ExpenseImageData params) async =>
      _iExpenseImageRepository.uploadExpenseImage(params);
}
