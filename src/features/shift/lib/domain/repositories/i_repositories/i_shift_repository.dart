import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:shift/applications/data/models/shift_form_data.dart';
import 'package:shift/applications/data/models/shift_delete_data.dart';
import 'package:shift/applications/data/models/shift_list_query.dart';
import 'package:shift/applications/data/models/shift_query.dart';

import '../../entities/shift_entity.dart';

abstract class IShiftRepository {
  Future<Either<IFailure, String>> saveShift(ShiftFormData shiftFormData);
  Future<Either<IFailure, bool>> updateShift(ShiftFormData shiftFormData);
  Future<Either<IFailure, bool>> deleteShift(ShiftDeleteData shiftDeleteData);
  Future<Either<IFailure, ShiftEntity>> getShift(ShiftQuery shiftQuery);

  Option<Stream<List<ShiftEntity>>> getStreamAllShifts(
      ShiftListQuery shiftListQuery);
}
