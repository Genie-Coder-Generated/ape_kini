import 'package:flutter/material.dart';

import 'package:app_style/app_style.dart';
import 'package:customer/views/widgets/create_customer_float_btn.dart';

import 'package:customer/views/widgets/customer_app_bar.dart';

import 'package:drawer/drawer.dart';

import 'package:customer/views/widgets/customer_list_loader.dart';

class CustomerScreen extends StatelessWidget {
  const CustomerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomerAppBar(),
      drawer: const AppDrawer(),
      body: Padding(
        padding: PaddingConstants.appScreenPadding,
        child: const CustomerListLoader(),
      ),
      floatingActionButton: const CreateCustomerFloatBtn(),
    );
  }
}
