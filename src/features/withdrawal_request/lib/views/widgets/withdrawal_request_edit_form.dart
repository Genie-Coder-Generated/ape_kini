import 'package:flutter/material.dart';
import 'package:withdrawal_request/constants/withdrawal_request_txt_const.dart';
import 'withdrawal_request_text_field.dart';
import 'withdrawal_request_form_submit_button.dart';
import 'package:withdrawal_request/domain/entities/withdrawal_request_entity.dart';
import 'package:withdrawal_request/view_models/edit_withdrawal_request_cubit/edit_withdrawal_request_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:data_parser/extensions/dart_data_type_parsers/double_extensions.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

class WithdrawalRequestEditForm extends StatelessWidget {
  const WithdrawalRequestEditForm({super.key, this.withdrawalRequest});

  final WithdrawalRequestEntity? withdrawalRequest;

  @override
  Widget build(BuildContext context) {
    final editWithdrawalRequestCubit =
        context.read<EditWithdrawalRequestCubit>();
    final formKey = editWithdrawalRequestCubit.formKey;

    return SingleChildScrollView(
      reverse: true,
      child: Form(
        key: formKey,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        onPopInvokedWithResult: (_, _) =>
            context.read<EditWithdrawalRequestCubit>().clear(),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: 16.0,
          children: <Widget>[
            Text(
              editWithdrawalRequestCubit.state.isUpdate ||
                      withdrawalRequest?.id != null
                  ? WithdrawalRequestTxtConst.updateWithdrawalRequest
                  : WithdrawalRequestTxtConst.newWithdrawalRequest,
              style: Theme.of(context).textTheme.titleLarge,
            ),

            // ----- WithdrawalRequest Account Number input Field -------
            WithdrawalRequestTextField(
              labelText:
                  WithdrawalRequestTxtConst.withdrawalRequestAccountNumber,
              hintText:
                  WithdrawalRequestTxtConst.enterWithdrawalRequestAccountNumber,
              fieldCubit: editWithdrawalRequestCubit.accountNumberFieldCubit,
            ),

            // ----- WithdrawalRequest Amount input Field -------
            WithdrawalRequestTextField(
              labelText: WithdrawalRequestTxtConst.withdrawalRequestAmount,
              hintText: WithdrawalRequestTxtConst.enterWithdrawalRequestAmount,
              fieldCubit: editWithdrawalRequestCubit.amountFieldCubit,
              keyboardType: TextInputType.number,
            ),

            // ----- WithdrawalRequest Processed At Date Time Picker -------
            AppDatePicker(
              cubit: context
                  .read<EditWithdrawalRequestCubit>()
                  .processedAtFieldCubit,
              labelText: 'Select Processed At',
              placeholderText: 'Tap to pick Processed At',
              formatter: DateFormat('yyyy-MM-dd'),
            ),

            // ----- WithdrawalRequest Shop ID input Field -------
            WithdrawalRequestTextField(
              labelText: WithdrawalRequestTxtConst.withdrawalRequestShopId,
              hintText: WithdrawalRequestTxtConst.enterWithdrawalRequestShopId,
              fieldCubit: editWithdrawalRequestCubit.shopIdFieldCubit,
            ),

            // ----- WithdrawalRequest Shop Name input Field -------
            WithdrawalRequestTextField(
              labelText: WithdrawalRequestTxtConst.withdrawalRequestShopName,
              hintText:
                  WithdrawalRequestTxtConst.enterWithdrawalRequestShopName,
              fieldCubit: editWithdrawalRequestCubit.shopNameFieldCubit,
            ),

            // ----- WithdrawalRequest Shop Img Url input Field -------
            WithdrawalRequestTextField(
              labelText: WithdrawalRequestTxtConst.withdrawalRequestShopImgUrl,
              hintText:
                  WithdrawalRequestTxtConst.enterWithdrawalRequestShopImgUrl,
              fieldCubit: editWithdrawalRequestCubit.shopImgUrlFieldCubit,
            ),

            // ----- WithdrawalRequest Processed By ID input Field -------
            WithdrawalRequestTextField(
              labelText:
                  WithdrawalRequestTxtConst.withdrawalRequestProcessedById,
              hintText:
                  WithdrawalRequestTxtConst.enterWithdrawalRequestProcessedById,
              fieldCubit: editWithdrawalRequestCubit.processedByIdFieldCubit,
            ),

            // ----- WithdrawalRequest Processed By Name input Field -------
            WithdrawalRequestTextField(
              labelText:
                  WithdrawalRequestTxtConst.withdrawalRequestProcessedByName,
              hintText: WithdrawalRequestTxtConst
                  .enterWithdrawalRequestProcessedByName,
              fieldCubit: editWithdrawalRequestCubit.processedByNameFieldCubit,
            ),

            const SizedBox(height: 8),

            WithdrawalRequestFormSubmitButton(
                withdrawalRequestId: withdrawalRequest?.id),
          ],
        ),
      ),
    );
  }
}
