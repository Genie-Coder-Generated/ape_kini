import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:re_payment/domain/entities/re_payment_entity.dart';
import 'package:re_payment/view_models/re_payment_selection_cubit/re_payment_selection_cubit.dart';
import 'package:re_payment/view_models/edit_re_payment_cubit/edit_re_payment_cubit.dart';
import 'package:app_style/app_style.dart';
import 'package:app_style/padding_constant.dart';
import 'package:reusable_image_widget/reusable_image_widget.dart';
import 'package:state_msg_builder/state_msg_builder.dart';

import 'package:reusable_button/reusable_button.dart';
import 'package:re_payment/constants/re_payment_txt_const.dart';

import 'package:data_parser/extensions/dart_data_type_parsers/double_extensions.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

import 're_payment_image_picker.dart';

class BuildRePaymentDetails extends StatelessWidget {
  const BuildRePaymentDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<RePaymentSelectionCubit, RePaymentSelectionState>(
      builder: (context, state) {
        if (state is RePaymentSelected) {
          final RePaymentEntity rePayment = state.rePaymentEntity;
          return Column(
            spacing: 16,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // ----- RePayment ReceiptUrl -------
              if (rePayment.receiptUrl == null)
                RePaymentImagePicker(imgUrl: rePayment.receiptUrl),
              if (rePayment.receiptUrl != null)
                AppCircleAvatar(imageSource: rePayment.receiptUrl, radius: 100),

              // ----- RePayment Note Info -------
              Text(rePayment.note ?? 'No note Available',
                  style: AppTextStyles.titleLarge),

              // ----- RePayment Amount Info -------
              Text(rePayment.amount.toString(),
                  style: AppTextStyles.titleLarge),
            ],
          );
        } else {
          return const StateMessageBuilder(title: 'No rePayment selected.');
        }
      },
    );
  }
}
