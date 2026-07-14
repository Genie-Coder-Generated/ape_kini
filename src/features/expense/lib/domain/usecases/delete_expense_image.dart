import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:expense/domain/repositories/i_repositories/i_expense_image_repository.dart';

class DeleteExpenseImage extends IEitherUseCase<bool, String> {
  final IExpenseImageRepository _iExpenseImageRepository;

  DeleteExpenseImage(this._iExpenseImageRepository);

  @override
  Future<Either<IFailure, bool>> call(String params) async =>
      _iExpenseImageRepository.deleteExpenseImage(params);
}
