import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:earning/applications/data/models/earning_form_data.dart';
import 'package:earning/applications/data/models/earning_delete_data.dart';
import 'package:earning/applications/data/models/earning_list_query.dart';
import 'package:earning/applications/data/models/earning_query.dart';

import '../../entities/earning_entity.dart';

abstract class IEarningRepository {
  Future<Either<IFailure, String>> saveEarning(EarningFormData earningFormData);
  Future<Either<IFailure, bool>> updateEarning(EarningFormData earningFormData);
  Future<Either<IFailure, bool>> deleteEarning(
      EarningDeleteData earningDeleteData);
  Future<Either<IFailure, EarningEntity>> getEarning(EarningQuery earningQuery);

  Option<Stream<List<EarningEntity>>> getStreamAllEarnings(
      EarningListQuery earningListQuery);
}
