import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:customer/domain/entities/customer_entity.dart';
import 'package:customer/view_models/customer_selection_cubit/customer_selection_cubit.dart';
import 'package:customer/view_models/edit_customer_cubit/edit_customer_cubit.dart';
import 'package:app_style/app_style.dart';
import 'package:app_style/padding_constant.dart';
import 'package:reusable_image_widget/reusable_image_widget.dart';
import 'package:state_msg_builder/state_msg_builder.dart';

import 'package:reusable_button/reusable_button.dart';
import 'package:customer/constants/customer_txt_const.dart';

import 'package:data_parser/extensions/dart_data_type_parsers/double_extensions.dart';

import 'package:data_parser/extensions/dart_data_type_parsers/double_extensions.dart';

import 'package:data_parser/extensions/dart_data_type_parsers/double_extensions.dart';

import 'package:data_parser/extensions/dart_data_type_parsers/double_extensions.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

import 'customer_image_picker.dart';

class BuildCustomerDetails extends StatelessWidget {
  const BuildCustomerDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CustomerSelectionCubit, CustomerSelectionState>(
      builder: (context, state) {
        if (state is CustomerSelected) {
          final CustomerEntity customer = state.customerEntity;
          return Column(
            spacing: 16,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // ----- Customer ImgUrl -------
              if (customer.imgUrl == null)
                CustomerImagePicker(imgUrl: customer.imgUrl),
              if (customer.imgUrl != null)
                AppCircleAvatar(imageSource: customer.imgUrl, radius: 100),

              // ----- Customer Name Info -------
              Text(customer.name ?? 'No name Available',
                  style: AppTextStyles.titleLarge),

              // ----- Customer TotalDue Info -------
              Text(customer.totalDue.toString(),
                  style: AppTextStyles.titleLarge),

              // ----- Customer TotalPaid Info -------
              Text(customer.totalPaid.toString(),
                  style: AppTextStyles.titleLarge),

              // ----- Customer TotalPurchases Info -------
              Text(customer.totalPurchases.toString(),
                  style: AppTextStyles.titleLarge),

              // ----- Customer PermittedDueAmount Info -------
              Text(customer.permittedDueAmount.toString(),
                  style: AppTextStyles.titleLarge),

              // ----- Customer LoyaltyPoints Info -------
              Text(customer.loyaltyPoints.toString(),
                  style: AppTextStyles.titleLarge),

              // ----- Customer DateOfBirth Date Time Picker -------
              // ---- todo! make CustomerDatePicker widget
              AppDatePicker(
                cubit: context.read<EditCustomerCubit>().dateOfBirthFieldCubit,
                labelText: 'Select Date Of Birth',
                placeholderText: 'Tap to pick Date Of Birth',
                formatter: DateFormat('yyyy-MM-dd'),
              ),

              // ----- Customer LastPurchaseDate Date Time Picker -------
              // ---- todo! make CustomerDatePicker widget
              AppDatePicker(
                cubit: context
                    .read<EditCustomerCubit>()
                    .lastPurchaseDateFieldCubit,
                labelText: 'Select Last Purchase Date',
                placeholderText: 'Tap to pick Last Purchase Date',
                formatter: DateFormat('yyyy-MM-dd'),
              ),
            ],
          );
        } else {
          return const StateMessageBuilder(title: 'No customer selected.');
        }
      },
    );
  }
}
