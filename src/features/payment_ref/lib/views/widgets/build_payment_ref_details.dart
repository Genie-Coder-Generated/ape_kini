import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:payment_ref/domain/entities/payment_ref_entity.dart';
import 'package:payment_ref/view_models/payment_ref_selection_cubit/payment_ref_selection_cubit.dart';
import 'package:payment_ref/view_models/edit_payment_ref_cubit/edit_payment_ref_cubit.dart';
import 'package:app_style/app_style.dart';
import 'package:app_style/padding_constant.dart';
import 'package:reusable_image_widget/reusable_image_widget.dart';
import 'package:state_msg_builder/state_msg_builder.dart';

import 'package:reusable_button/reusable_button.dart';
import 'package:payment_ref/constants/payment_ref_txt_const.dart';

import 'package:data_parser/extensions/dart_data_type_parsers/double_extensions.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

class BuildPaymentRefDetails extends StatelessWidget {
  const BuildPaymentRefDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PaymentRefSelectionCubit, PaymentRefSelectionState>(
      builder: (context, state) {
        if (state is PaymentRefSelected) {
          final PaymentRefEntity paymentRef = state.paymentRefEntity;
          return Column(
            spacing: 16,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // ----- PaymentRef PaymentId Info -------
              Text(paymentRef.paymentId ?? 'No paymentId Available',
                  style: AppTextStyles.titleLarge),

              // ----- PaymentRef ReferenceId Info -------
              Text(paymentRef.referenceId ?? 'No referenceId Available',
                  style: AppTextStyles.titleLarge),

              // ----- PaymentRef ReferenceLabel Info -------
              Text(paymentRef.referenceLabel ?? 'No referenceLabel Available',
                  style: AppTextStyles.titleLarge),

              // ----- PaymentRef Amount Info -------
              Text(paymentRef.amount.toString(),
                  style: AppTextStyles.titleLarge),
            ],
          );
        } else {
          return const StateMessageBuilder(title: 'No paymentRef selected.');
        }
      },
    );
  }
}
