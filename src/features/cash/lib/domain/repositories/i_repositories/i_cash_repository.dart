import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:cash/applications/data/models/cash_form_data.dart';
import 'package:cash/applications/data/models/cash_delete_data.dart';
import 'package:cash/applications/data/models/cash_list_query.dart';
import 'package:cash/applications/data/models/cash_query.dart';

import '../../entities/cash_entity.dart';

abstract class ICashRepository {
  Future<Either<IFailure, String>> saveCash(CashFormData cashFormData);
  Future<Either<IFailure, bool>> updateCash(CashFormData cashFormData);
  Future<Either<IFailure, bool>> deleteCash(CashDeleteData cashDeleteData);
  Future<Either<IFailure, CashEntity>> getCash(CashQuery cashQuery);

  Option<Stream<List<CashEntity>>> getStreamAllCashs(
      CashListQuery cashListQuery);
}
