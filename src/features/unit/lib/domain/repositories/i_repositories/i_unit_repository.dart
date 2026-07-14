import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:unit/applications/data/models/unit_form_data.dart';
import 'package:unit/applications/data/models/unit_delete_data.dart';
import 'package:unit/applications/data/models/unit_list_query.dart';
import 'package:unit/applications/data/models/unit_query.dart';

import '../../entities/unit_entity.dart';

abstract class IUnitRepository {
  Future<Either<IFailure, String>> saveUnit(UnitFormData unitFormData);
  Future<Either<IFailure, bool>> updateUnit(UnitFormData unitFormData);
  Future<Either<IFailure, bool>> deleteUnit(UnitDeleteData unitDeleteData);
  Future<Either<IFailure, UnitEntity>> getUnit(UnitQuery unitQuery);

  Future<Either<IFailure, List<UnitEntity>>> getAllUnits(
      UnitListQuery unitListQuery);
}
