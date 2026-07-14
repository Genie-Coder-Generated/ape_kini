import 'package:order_item/applications/data/models/order_item_delete_data.dart';
import 'package:order_item/applications/data/models/order_item_form_data.dart';
import 'package:order_item/constants/order_item_txt_const.dart';
import 'package:order_item/domain/usecases/delete_order_item.dart';
import 'package:order_item/domain/usecases/save_order_item.dart';
import 'package:order_item/domain/usecases/update_order_item.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:dartz/dartz.dart';

class OrderItemDataManager {
  final SaveOrderItem saveOrderItem;
  final UpdateOrderItem updateOrderItem;
  final DeleteOrderItem deleteOrderItem;

  OrderItemDataManager({
    required this.saveOrderItem,
    required this.updateOrderItem,
    required this.deleteOrderItem,
  });

  Future<String?> saveOrderItemInfo({
    required OrderItemFormData orderItemFormData,
  }) async {
    final Either<IFailure, String> eitherResponse = await saveOrderItem(
      orderItemFormData,
    );

    return eitherResponse.handleReport(
      successMsg: OrderItemTxtConst.orderItemSavedSuccessfully,
    );
  }

  Future<void> updateOrderItemInfo({
    required OrderItemFormData orderItemFormData,
  }) async {
    final Either<IFailure, bool> eitherResponse = await updateOrderItem(
      orderItemFormData,
    );

    eitherResponse.handleReport(
      successMsg: OrderItemTxtConst.orderItemUpdatedSuccessfully,
    );
  }

  Future<void> deleteOrderItemInfo({
    required OrderItemDeleteData orderItemDeleteData,
  }) async {
    final Either<IFailure, bool> eitherResponse = await deleteOrderItem(
      orderItemDeleteData,
    );

    eitherResponse.handleReport(
      successMsg: OrderItemTxtConst.orderItemDeletedSuccessfully,
    );
  }
}
