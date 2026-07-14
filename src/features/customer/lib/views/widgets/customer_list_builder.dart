import 'package:flutter/material.dart';
import 'package:customer/domain/entities/customer_entity.dart';
import 'package:reusable_list_view/reusable_list_view.dart';
import 'package:customer/views/widgets/customer_list_item.dart';

class CustomerListBuilder extends StatelessWidget {
  const CustomerListBuilder({super.key, required this.customers});

  final List<CustomerEntity> customers;

  @override
  Widget build(BuildContext context) {
    return AppListViewBuilder<CustomerEntity>(
      listData: customers,
      child: (CustomerEntity customer) => CustomerListItem(customer: customer),
    );
  }
}
