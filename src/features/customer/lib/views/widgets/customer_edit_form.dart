import 'package:flutter/material.dart';
import 'package:customer/constants/customer_txt_const.dart';
import 'customer_text_field.dart';
import 'customer_form_submit_button.dart';
import 'package:customer/domain/entities/customer_entity.dart';
import 'package:customer/view_models/edit_customer_cubit/edit_customer_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:customer/views/widgets/customer_image_picker.dart';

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

class CustomerEditForm extends StatelessWidget {
  const CustomerEditForm({super.key, this.customer});

  final CustomerEntity? customer;

  @override
  Widget build(BuildContext context) {
    final editCustomerCubit = context.read<EditCustomerCubit>();
    final formKey = editCustomerCubit.formKey;

    return SingleChildScrollView(
      reverse: true,
      child: Form(
        key: formKey,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        onPopInvokedWithResult: (_, _) =>
            context.read<EditCustomerCubit>().clear(),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: 16.0,
          children: <Widget>[
            Text(
              editCustomerCubit.state.isUpdate || customer?.id != null
                  ? CustomerTxtConst.updateCustomer
                  : CustomerTxtConst.newCustomer,
              style: Theme.of(context).textTheme.titleLarge,
            ),

            // ----- Customer Img Url Picker -------
            CustomerImagePicker(
              imgUrl: customer?.imgUrl,
              onChanged: context
                  .read<EditCustomerCubit>()
                  .imgUrlFieldCubit
                  .selectImage,
            ),

            // ----- Customer Name input Field -------
            CustomerTextField(
              labelText: CustomerTxtConst.customerName,
              hintText: CustomerTxtConst.enterCustomerName,
              fieldCubit: editCustomerCubit.nameFieldCubit,
              keyboardType: TextInputType.name,
            ),

            // ----- Customer Total Due input Field -------
            CustomerTextField(
              labelText: CustomerTxtConst.customerTotalDue,
              hintText: CustomerTxtConst.enterCustomerTotalDue,
              fieldCubit: editCustomerCubit.totalDueFieldCubit,
              keyboardType: TextInputType.number,
            ),

            // ----- Customer Email input Field -------
            CustomerTextField(
              labelText: CustomerTxtConst.customerEmail,
              hintText: CustomerTxtConst.enterCustomerEmail,
              fieldCubit: editCustomerCubit.emailFieldCubit,
              keyboardType: TextInputType.emailAddress,
            ),

            // ----- Customer Phone Number input Field -------
            CustomerTextField(
              labelText: CustomerTxtConst.customerPhoneNumber,
              hintText: CustomerTxtConst.enterCustomerPhoneNumber,
              fieldCubit: editCustomerCubit.phoneNumberFieldCubit,
              keyboardType: TextInputType.phone,
            ),

            // ----- Customer Total Paid input Field -------
            CustomerTextField(
              labelText: CustomerTxtConst.customerTotalPaid,
              hintText: CustomerTxtConst.enterCustomerTotalPaid,
              fieldCubit: editCustomerCubit.totalPaidFieldCubit,
              keyboardType: TextInputType.number,
            ),

            // ----- Customer Total Purchases input Field -------
            CustomerTextField(
              labelText: CustomerTxtConst.customerTotalPurchases,
              hintText: CustomerTxtConst.enterCustomerTotalPurchases,
              fieldCubit: editCustomerCubit.totalPurchasesFieldCubit,
            ),

            // ----- Customer Permitted Due Amount input Field -------
            CustomerTextField(
              labelText: CustomerTxtConst.customerPermittedDueAmount,
              hintText: CustomerTxtConst.enterCustomerPermittedDueAmount,
              fieldCubit: editCustomerCubit.permittedDueAmountFieldCubit,
              keyboardType: TextInputType.number,
            ),

            // ----- Customer Loyalty Points input Field -------
            CustomerTextField(
              labelText: CustomerTxtConst.customerLoyaltyPoints,
              hintText: CustomerTxtConst.enterCustomerLoyaltyPoints,
              fieldCubit: editCustomerCubit.loyaltyPointsFieldCubit,
              keyboardType: TextInputType.number,
            ),

            // ----- Customer Date Of Birth Date Time Picker -------
            AppDatePicker(
              cubit: context.read<EditCustomerCubit>().dateOfBirthFieldCubit,
              labelText: 'Select Date Of Birth',
              placeholderText: 'Tap to pick Date Of Birth',
              formatter: DateFormat('yyyy-MM-dd'),
            ),

            // ----- Customer Last Purchase Date Date Time Picker -------
            AppDatePicker(
              cubit:
                  context.read<EditCustomerCubit>().lastPurchaseDateFieldCubit,
              labelText: 'Select Last Purchase Date',
              placeholderText: 'Tap to pick Last Purchase Date',
              formatter: DateFormat('yyyy-MM-dd'),
            ),

            // ----- Customer Notes input Field -------
            CustomerTextField(
              labelText: CustomerTxtConst.customerNotes,
              hintText: CustomerTxtConst.enterCustomerNotes,
              fieldCubit: editCustomerCubit.notesFieldCubit,
            ),

            const SizedBox(height: 8),

            CustomerFormSubmitButton(customerId: customer?.id),
          ],
        ),
      ),
    );
  }
}
