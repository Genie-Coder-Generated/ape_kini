import 'package:flutter/material.dart';

import 'package:due/views/widgets/create_due_float_btn.dart';
import 'package:payment/views/widgets/create_payment_float_btn.dart';
import 'package:order/views/widgets/create_order_float_btn.dart';

/// Floating action buttons used in the Customer Details TabBar screens.
abstract class CustomerDetailsTabFabButtons {
  static List<Widget> build() => const [
        CreateDueFloatBtn(),
        CreatePaymentFloatBtn(),
        CreateOrderFloatBtn(),
      ];
}
