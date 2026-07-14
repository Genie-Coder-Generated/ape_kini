import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:unit/assets/mock_data/fake_unit_data.dart';
import 'package:unit/view_models/save_unit_list_cubit/save_unit_list_cubit.dart';
import 'package:app_style/app_style.dart';
import 'package:reusable_button/reusable_button.dart';

class UnitListSaveRequestForm extends StatelessWidget {
  const UnitListSaveRequestForm({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: AppButton(
        title: 'Save',
        onPressed: () =>
            context.read<SaveUnitListCubit>().saveUnits(units: fakeUnits),
      ),
    );
  }
}
