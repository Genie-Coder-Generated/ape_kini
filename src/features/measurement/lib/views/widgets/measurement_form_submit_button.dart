import 'package:measurement/constants/measurement_txt_const.dart';
import 'package:measurement/view_models/edit_measurement_cubit/edit_measurement_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:reusable_button/reusable_button.dart';
import 'package:submission_state/submission_state.dart';

class MeasurementFormSubmitButton extends StatelessWidget {
  final String? measurementId;

  const MeasurementFormSubmitButton({super.key, required this.measurementId});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<EditMeasurementCubit, EditMeasurementState>(
      listenWhen: (prev, curr) => prev.formStatus != curr.formStatus,
      listener: _handleListener,
      buildWhen: (prev, curr) => prev.formStatus != curr.formStatus,
      builder: (context, state) {
        final isLoading = state.formStatus is FormSubmitting;
        final cubit = context.read<EditMeasurementCubit>();

        return AppButton(
          title: measurementId == null
              ? MeasurementTxtConst.save
              : MeasurementTxtConst.update,
          loading: isLoading,
          disableTouchWhenLoading: true,
          onPressed: () =>
              cubit.submitMeasurementForm(measurementId: measurementId),
        );
      },
    );
  }

  void _handleListener(BuildContext context, EditMeasurementState state) {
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
