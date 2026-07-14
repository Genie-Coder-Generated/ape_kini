import 'package:flutter/material.dart';
import 'package:unit/constants/unit_txt_const.dart';
import 'unit_text_field.dart';
import 'unit_form_submit_button.dart';
import 'package:unit/domain/entities/unit_entity.dart';
import 'package:unit/view_models/edit_unit_cubit/edit_unit_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:data_parser/extensions/dart_data_type_parsers/double_extensions.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

class UnitEditForm extends StatelessWidget {
  const UnitEditForm({super.key, this.unit});

  final UnitEntity? unit;

  @override
  Widget build(BuildContext context) {
    final editUnitCubit = context.read<EditUnitCubit>();
    final formKey = editUnitCubit.formKey;

    return SingleChildScrollView(
      reverse: true,
      child: Form(
        key: formKey,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        onPopInvokedWithResult: (_, _) =>
            context.read<EditUnitCubit>().clear(),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: 16.0,
          children: <Widget>[
            Text(
              editUnitCubit.state.isUpdate || unit?.unitId != null
                  ? UnitTxtConst.updateUnit
                  : UnitTxtConst.newUnit,
              style: Theme.of(context).textTheme.titleLarge,
            ),

            // ----- Unit Unit Name input Field -------
            UnitTextField(
              labelText: UnitTxtConst.unitUnitName,
              hintText: UnitTxtConst.enterUnitUnitName,
              fieldCubit: editUnitCubit.unitNameFieldCubit,
              keyboardType: TextInputType.name,
            ),

            // ----- Unit Short Name input Field -------
            UnitTextField(
              labelText: UnitTxtConst.unitShortName,
              hintText: UnitTxtConst.enterUnitShortName,
              fieldCubit: editUnitCubit.shortNameFieldCubit,
              keyboardType: TextInputType.name,
            ),

            // ----- Unit Conversion Factor input Field -------
            UnitTextField(
              labelText: UnitTxtConst.unitConversionFactor,
              hintText: UnitTxtConst.enterUnitConversionFactor,
              fieldCubit: editUnitCubit.conversionFactorFieldCubit,
              keyboardType: TextInputType.number,
            ),

            const SizedBox(height: 8),

            UnitFormSubmitButton(unitId: unit?.unitId),
          ],
        ),
      ),
    );
  }
}
