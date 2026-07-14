import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:expense/applications/data/models/expense_image_data.dart';

abstract class IExpenseImageRepository {
  Future<Either<IFailure, String>> uploadExpenseImage(
      ExpenseImageData expenseImageData);
  Future<Either<IFailure, bool>> deleteExpenseImage(String imgUrl);
}
