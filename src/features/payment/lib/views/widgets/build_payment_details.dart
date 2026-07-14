import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:payment/domain/entities/payment_entity.dart';
import 'package:payment/view_models/payment_selection_cubit/payment_selection_cubit.dart';
import 'package:payment/view_models/edit_payment_cubit/edit_payment_cubit.dart';
import 'package:app_style/app_style.dart';
import 'package:app_style/padding_constant.dart';
import 'package:reusable_image_widget/reusable_image_widget.dart';
import 'package:state_msg_builder/state_msg_builder.dart';

import 'package:reusable_button/reusable_button.dart';
import 'package:payment/constants/payment_txt_const.dart';

import 'package:data_parser/extensions/dart_data_type_parsers/double_extensions.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

class BuildPaymentDetails extends StatelessWidget {
  const BuildPaymentDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PaymentSelectionCubit, PaymentSelectionState>(
      builder: (context, state) {
        if (state is PaymentSelected) {
          final PaymentEntity payment = state.paymentEntity;
          return Column(
            spacing: 16,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // ----- Payment Amount Info -------
              Text(payment.amount.toString(), style: AppTextStyles.titleLarge),
            ],
          );
        } else {
          return const StateMessageBuilder(title: 'No payment selected.');
        }
      },
    );
  }
}
