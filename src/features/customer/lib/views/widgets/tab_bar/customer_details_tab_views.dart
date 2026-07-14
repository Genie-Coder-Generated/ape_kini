import 'package:flutter/material.dart';

import 'package:due/views/screens/due_screen.dart';
import 'package:payment/views/screens/payment_screen.dart';
import 'package:order/views/screens/order_screen.dart';

/// Customer Details TabBarView.
abstract class CustomerDetailsTabViews {
  static List<Widget> build() => const [
        DueScreen(),
        PaymentScreen(),
        OrderScreen(),
      ];
}
