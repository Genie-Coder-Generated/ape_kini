import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:delivery_item/applications/data/models/delivery_item_form_data.dart';
import 'package:delivery_item/applications/data/models/delivery_item_delete_data.dart';
import 'package:delivery_item/applications/data/models/delivery_item_list_query.dart';
import 'package:delivery_item/applications/data/models/delivery_item_query.dart';

import '../../entities/delivery_item_entity.dart';

abstract class IDeliveryItemRepository {
  Future<Either<IFailure, String>> saveDeliveryItem(
      DeliveryItemFormData deliveryItemFormData);
  Future<Either<IFailure, bool>> updateDeliveryItem(
      DeliveryItemFormData deliveryItemFormData);
  Future<Either<IFailure, bool>> deleteDeliveryItem(
      DeliveryItemDeleteData deliveryItemDeleteData);
  Future<Either<IFailure, DeliveryItemEntity>> getDeliveryItem(
      DeliveryItemQuery deliveryItemQuery);

  Option<Stream<List<DeliveryItemEntity>>> getStreamAllDeliveryItems(
      DeliveryItemListQuery deliveryItemListQuery);
}
