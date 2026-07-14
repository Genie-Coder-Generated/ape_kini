import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sell_transaction/domain/entities/sell_transaction_entity.dart';
import 'package:sell_transaction/view_models/sell_transaction_selection_cubit/sell_transaction_selection_cubit.dart';
import 'package:sell_transaction/view_models/edit_sell_transaction_cubit/edit_sell_transaction_cubit.dart';
import 'package:app_style/app_style.dart';
import 'package:app_style/padding_constant.dart';
import 'package:reusable_image_widget/reusable_image_widget.dart';
import 'package:state_msg_builder/state_msg_builder.dart';

import 'package:reusable_button/reusable_button.dart';
import 'package:sell_transaction/constants/sell_transaction_txt_const.dart';

import 'package:data_parser/extensions/dart_data_type_parsers/double_extensions.dart';

import 'package:data_parser/extensions/dart_data_type_parsers/double_extensions.dart';

import 'package:data_parser/extensions/dart_data_type_parsers/double_extensions.dart';

import 'package:data_parser/extensions/dart_data_type_parsers/double_extensions.dart';

import 'package:data_parser/extensions/dart_data_type_parsers/double_extensions.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

class BuildSellTransactionDetails extends StatelessWidget {
  const BuildSellTransactionDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SellTransactionSelectionCubit,
        SellTransactionSelectionState>(
      builder: (context, state) {
        if (state is SellTransactionSelected) {
          final SellTransactionEntity sellTransaction =
              state.sellTransactionEntity;
          return Column(
            spacing: 16,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // ----- SellTransaction QuantityInSellingUnit Info -------
              Text(sellTransaction.quantityInSellingUnit.toString(),
                  style: AppTextStyles.titleLarge),

              // ----- SellTransaction QuantitySoldInBaseUnit Info -------
              Text(sellTransaction.quantitySoldInBaseUnit.toString(),
                  style: AppTextStyles.titleLarge),

              // ----- SellTransaction TotalDiscount Info -------
              Text(sellTransaction.totalDiscount.toString(),
                  style: AppTextStyles.titleLarge),

              // ----- SellTransaction OfferFreeQuantity Info -------
              Text(sellTransaction.offerFreeQuantity.toString(),
                  style: AppTextStyles.titleLarge),

              // ----- SellTransaction VatAmount Info -------
              Text(sellTransaction.vatAmount.toString(),
                  style: AppTextStyles.titleLarge),

              // ----- SellTransaction GrossRevenue Info -------
              Text(sellTransaction.grossRevenue.toString(),
                  style: AppTextStyles.titleLarge),

              // ----- SellTransaction TotalPaid Info -------
              Text(sellTransaction.totalPaid.toString(),
                  style: AppTextStyles.titleLarge),

              // ----- SellTransaction TotalCost Info -------
              Text(sellTransaction.totalCost.toString(),
                  style: AppTextStyles.titleLarge),

              // ----- SellTransaction Profit Info -------
              Text(sellTransaction.profit.toString(),
                  style: AppTextStyles.titleLarge),
            ],
          );
        } else {
          return const StateMessageBuilder(
              title: 'No sellTransaction selected.');
        }
      },
    );
  }
}
