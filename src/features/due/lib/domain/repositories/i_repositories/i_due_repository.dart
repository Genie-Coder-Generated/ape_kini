import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:due/applications/data/models/due_form_data.dart';
import 'package:due/applications/data/models/due_delete_data.dart';
import 'package:due/applications/data/models/due_list_query.dart';
import 'package:due/applications/data/models/due_query.dart';

import '../../entities/due_entity.dart';

abstract class IDueRepository {
  Future<Either<IFailure, String>> saveDue(DueFormData dueFormData);
  Future<Either<IFailure, bool>> updateDue(DueFormData dueFormData);
  Future<Either<IFailure, bool>> deleteDue(DueDeleteData dueDeleteData);
  Future<Either<IFailure, DueEntity>> getDue(DueQuery dueQuery);

  Option<Stream<List<DueEntity>>> getStreamAllDues(DueListQuery dueListQuery);
}
