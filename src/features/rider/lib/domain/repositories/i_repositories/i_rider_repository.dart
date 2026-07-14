import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:rider/applications/data/models/rider_form_data.dart';
import 'package:rider/applications/data/models/rider_delete_data.dart';
import 'package:rider/applications/data/models/rider_list_query.dart';
import 'package:rider/applications/data/models/rider_query.dart';

import '../../entities/rider_entity.dart';

abstract class IRiderRepository {
  Future<Either<IFailure, String>> saveRider(RiderFormData riderFormData);
  Future<Either<IFailure, bool>> updateRider(RiderFormData riderFormData);
  Future<Either<IFailure, bool>> deleteRider(RiderDeleteData riderDeleteData);
  Future<Either<IFailure, RiderEntity>> getRider(RiderQuery riderQuery);

  Option<Stream<List<RiderEntity>>> getStreamAllRiders(
      RiderListQuery riderListQuery);
}
