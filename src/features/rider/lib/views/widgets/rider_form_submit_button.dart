import 'package:rider/constants/rider_txt_const.dart';
import 'package:rider/view_models/edit_rider_cubit/edit_rider_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:reusable_button/reusable_button.dart';
import 'package:submission_state/submission_state.dart';

class RiderFormSubmitButton extends StatelessWidget {
  final String? riderId;

  const RiderFormSubmitButton({super.key, required this.riderId});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<EditRiderCubit, EditRiderState>(
      listenWhen: (prev, curr) => prev.formStatus != curr.formStatus,
      listener: _handleListener,
      buildWhen: (prev, curr) => prev.formStatus != curr.formStatus,
      builder: (context, state) {
        final isLoading = state.formStatus is FormSubmitting;
        final cubit = context.read<EditRiderCubit>();

        return AppButton(
          title: riderId == null ? RiderTxtConst.save : RiderTxtConst.update,
          loading: isLoading,
          disableTouchWhenLoading: true,
          onPressed: () => cubit.submitRiderForm(riderId: riderId),
        );
      },
    );
  }

  void _handleListener(BuildContext context, EditRiderState state) {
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
