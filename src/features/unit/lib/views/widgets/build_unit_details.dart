import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:unit/domain/entities/unit_entity.dart';
import 'package:unit/view_models/unit_selection_cubit/unit_selection_cubit.dart';
import 'package:unit/view_models/edit_unit_cubit/edit_unit_cubit.dart';
import 'package:app_style/app_style.dart';
import 'package:app_style/padding_constant.dart';
import 'package:reusable_image_widget/reusable_image_widget.dart';
import 'package:state_msg_builder/state_msg_builder.dart';

import 'package:reusable_button/reusable_button.dart';
import 'package:unit/constants/unit_txt_const.dart';

import 'package:data_parser/extensions/dart_data_type_parsers/double_extensions.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

class BuildUnitDetails extends StatelessWidget {
  const BuildUnitDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<UnitSelectionCubit, UnitSelectionState>(
      builder: (context, state) {
        if (state is UnitSelected) {
          final UnitEntity unit = state.unitEntity;
          return Column(
            spacing: 16,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // ----- Unit UnitName Info -------
              Text(unit.unitName ?? 'No unitName Available',
                  style: AppTextStyles.titleLarge),

              // ----- Unit ShortName Info -------
              Text(unit.shortName ?? 'No shortName Available',
                  style: AppTextStyles.titleLarge),

              // ----- Unit ConversionFactor Info -------
              Text(unit.conversionFactor.toString(),
                  style: AppTextStyles.titleLarge),
            ],
          );
        } else {
          return const StateMessageBuilder(title: 'No unit selected.');
        }
      },
    );
  }
}
