import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:order/applications/data/models/order_form_data.dart';
import 'package:order/applications/data/models/order_delete_data.dart';
import 'package:order/applications/data/models/order_list_query.dart';
import 'package:order/applications/data/models/order_query.dart';

import '../../entities/order_entity.dart';

abstract class IOrderRepository {
  Future<Either<IFailure, String>> saveOrder(OrderFormData orderFormData);
  Future<Either<IFailure, bool>> updateOrder(OrderFormData orderFormData);
  Future<Either<IFailure, bool>> deleteOrder(OrderDeleteData orderDeleteData);
  Future<Either<IFailure, OrderEntity>> getOrder(OrderQuery orderQuery);

  Option<Stream<List<OrderEntity>>> getStreamAllOrders(
      OrderListQuery orderListQuery);
}
