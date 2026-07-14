import 'package:order/applications/data/models/order_delete_data.dart';
import 'package:order/applications/data/models/order_form_data.dart';
import 'package:order/constants/order_txt_const.dart';
import 'package:order/domain/usecases/delete_order.dart';
import 'package:order/domain/usecases/save_order.dart';
import 'package:order/domain/usecases/update_order.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:dartz/dartz.dart';

class OrderDataManager {
  final SaveOrder saveOrder;
  final UpdateOrder updateOrder;
  final DeleteOrder deleteOrder;

  OrderDataManager({
    required this.saveOrder,
    required this.updateOrder,
    required this.deleteOrder,
  });

  Future<String?> saveOrderInfo({
    required OrderFormData orderFormData,
  }) async {
    final Either<IFailure, String> eitherResponse = await saveOrder(
      orderFormData,
    );

    return eitherResponse.handleReport(
      successMsg: OrderTxtConst.orderSavedSuccessfully,
    );
  }

  Future<void> updateOrderInfo({
    required OrderFormData orderFormData,
  }) async {
    final Either<IFailure, bool> eitherResponse = await updateOrder(
      orderFormData,
    );

    eitherResponse.handleReport(
      successMsg: OrderTxtConst.orderUpdatedSuccessfully,
    );
  }

  Future<void> deleteOrderInfo({
    required OrderDeleteData orderDeleteData,
  }) async {
    final Either<IFailure, bool> eitherResponse = await deleteOrder(
      orderDeleteData,
    );

    eitherResponse.handleReport(
      successMsg: OrderTxtConst.orderDeletedSuccessfully,
    );
  }
}
