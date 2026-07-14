import 'package:unit/constants/unit_txt_const.dart';
import 'package:unit/view_models/edit_unit_cubit/edit_unit_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:reusable_button/reusable_button.dart';
import 'package:submission_state/submission_state.dart';

class UnitFormSubmitButton extends StatelessWidget {
  final String? unitId;

  const UnitFormSubmitButton({super.key, required this.unitId});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<EditUnitCubit, EditUnitState>(
      listenWhen: (prev, curr) => prev.formStatus != curr.formStatus,
      listener: _handleListener,
      buildWhen: (prev, curr) => prev.formStatus != curr.formStatus,
      builder: (context, state) {
        final isLoading = state.formStatus is FormSubmitting;
        final cubit = context.read<EditUnitCubit>();

        return AppButton(
          title: unitId == null ? UnitTxtConst.save : UnitTxtConst.update,
          loading: isLoading,
          disableTouchWhenLoading: true,
          onPressed: () => cubit.submitUnitForm(unitId: unitId),
        );
      },
    );
  }

  void _handleListener(BuildContext context, EditUnitState state) {
    if (state.formStatus is SubmissionSuccess) {
      Navigator.pop(context); // Close bottom sheet
    } else if (state.formStatus is SubmissionFailed) {
      final error = (state.formStatus as SubmissionFailed).message;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(error)));
    }
  }
}
