import 'package:flutter/material.dart';
import 'package:customer/domain/entities/customer_entity.dart';
import 'package:customer/views/widgets/customer_details_list_item.dart';
import 'package:reusable_list_view/reusable_list_view.dart';

class CustomerDetailsListBuilder extends StatelessWidget {
  const CustomerDetailsListBuilder({super.key, required this.customers});

  final List<CustomerEntity> customers;

  @override
  Widget build(BuildContext context) {
    return AppSingleChildScrollViewWithScrollController<CustomerEntity>(
      child: Column(
        children: customers
            .map((CustomerEntity customer) =>
                CustomerDetailsListItem(customer: customer))
            .toList(),
      ),
    );
  }
}
