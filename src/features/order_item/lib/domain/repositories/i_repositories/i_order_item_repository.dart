import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:order_item/applications/data/models/order_item_form_data.dart';
import 'package:order_item/applications/data/models/order_item_delete_data.dart';
import 'package:order_item/applications/data/models/order_item_list_query.dart';
import 'package:order_item/applications/data/models/order_item_query.dart';

import '../../entities/order_item_entity.dart';

abstract class IOrderItemRepository {
  Future<Either<IFailure, String>> saveOrderItem(
      OrderItemFormData orderItemFormData);
  Future<Either<IFailure, bool>> updateOrderItem(
      OrderItemFormData orderItemFormData);
  Future<Either<IFailure, bool>> deleteOrderItem(
      OrderItemDeleteData orderItemDeleteData);
  Future<Either<IFailure, OrderItemEntity>> getOrderItem(
      OrderItemQuery orderItemQuery);

  Option<Stream<List<OrderItemEntity>>> getStreamAllOrderItems(
      OrderItemListQuery orderItemListQuery);
}
