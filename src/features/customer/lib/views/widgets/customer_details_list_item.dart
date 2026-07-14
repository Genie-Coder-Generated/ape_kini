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

class CustomerDetailsListItem extends StatelessWidget {
  const CustomerDetailsListItem({
    super.key,
    required this.customer,
  });

  final CustomerEntity customer;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => context
          .read<CustomerSelectionCubit>()
          .selectCustomer(customerEntity: customer),
      child: Card(
        elevation: 4.0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.0)),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            children: [
              AppCircleAvatar(imageSource: customer.imgUrl),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      customer.name ?? 'Name',
                      style: AppTextStyles.titleSmall,
                    ),
                  ],
                ),
              ),
              Text(
                customer.totalDue?.toFormattedString() ?? '',
                style: AppTextStyles.caption,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
