import 'package:shift/constants/shift_txt_const.dart';
import 'package:shift/view_models/edit_shift_cubit/edit_shift_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:reusable_button/reusable_button.dart';
import 'package:submission_state/submission_state.dart';

class ShiftFormSubmitButton extends StatelessWidget {
  final String? shiftId;

  const ShiftFormSubmitButton({super.key, required this.shiftId});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<EditShiftCubit, EditShiftState>(
      listenWhen: (prev, curr) => prev.formStatus != curr.formStatus,
      listener: _handleListener,
      buildWhen: (prev, curr) => prev.formStatus != curr.formStatus,
      builder: (context, state) {
        final isLoading = state.formStatus is FormSubmitting;
        final cubit = context.read<EditShiftCubit>();

        return AppButton(
          title: shiftId == null ? ShiftTxtConst.save : ShiftTxtConst.update,
          loading: isLoading,
          disableTouchWhenLoading: true,
          onPressed: () => cubit.submitShiftForm(shiftId: shiftId),
        );
      },
    );
  }

  void _handleListener(BuildContext context, EditShiftState state) {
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
