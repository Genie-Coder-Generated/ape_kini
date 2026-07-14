import 'package:data_parser/data_parser.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:customer/domain/entities/customer_entity.dart';
import 'package:customer/view_models/customer_selection_cubit/customer_selection_cubit.dart';
import 'package:app_style/app_style.dart';

import 'package:reusable_image_widget/reusable_image_widget.dart';
import 'package:data_parser/data_parser.dart';
import 'package:data_parser/data_parser.dart';
import 'package:data_parser/data_parser.dart';
import 'package:data_parser/data_parser.dart';
import 'package:date_time_converter/extensions/time_ago_extension.dart';

class CustomerListItem extends StatelessWidget {
  const CustomerListItem({
    super.key,
    required this.customer,
  });

  final CustomerEntity customer;

  @override
  Widget build(BuildContext context) {
    // ToDo! Add Your Required List Item Design
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: Card(
        elevation: 4.0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8.0),
        ),
        child: ListTile(
          onTap: () => context
              .read<CustomerSelectionCubit>()
              .selectCustomer(customerEntity: customer),
          contentPadding: const EdgeInsets.all(16.0),
          leading: AppCircleAvatar(imageSource: customer.imgUrl),
          title: Text(
            customer.name ?? 'Name',
            style: AppTextStyles.titleSmall,
          ),
          trailing: Text(
            customer.totalDue?.toFormattedString() ?? '',
            style: AppTextStyles.caption,
          ),
        ),
      ),
    );
  }
}
