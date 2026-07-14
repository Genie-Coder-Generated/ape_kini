import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:delivery/applications/data/models/delivery_form_data.dart';
import 'package:delivery/applications/data/models/delivery_delete_data.dart';
import 'package:delivery/applications/data/models/delivery_list_query.dart';
import 'package:delivery/applications/data/models/delivery_query.dart';

import '../../entities/delivery_entity.dart';

abstract class IDeliveryRepository {
  Future<Either<IFailure, String>> saveDelivery(
      DeliveryFormData deliveryFormData);
  Future<Either<IFailure, bool>> updateDelivery(
      DeliveryFormData deliveryFormData);
  Future<Either<IFailure, bool>> deleteDelivery(
      DeliveryDeleteData deliveryDeleteData);
  Future<Either<IFailure, DeliveryEntity>> getDelivery(
      DeliveryQuery deliveryQuery);

  Option<Stream<List<DeliveryEntity>>> getStreamAllDeliveries(
      DeliveryListQuery deliveryListQuery);
}
