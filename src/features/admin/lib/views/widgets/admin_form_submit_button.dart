import 'package:admin/constants/admin_txt_const.dart';
import 'package:admin/view_models/edit_admin_cubit/edit_admin_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:reusable_button/reusable_button.dart';
import 'package:submission_state/submission_state.dart';

class AdminFormSubmitButton extends StatelessWidget {
  final String? adminId;

  const AdminFormSubmitButton({super.key, required this.adminId});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<EditAdminCubit, EditAdminState>(
      listenWhen: (prev, curr) => prev.formStatus != curr.formStatus,
      listener: _handleListener,
      buildWhen: (prev, curr) => prev.formStatus != curr.formStatus,
      builder: (context, state) {
        final isLoading = state.formStatus is FormSubmitting;
        final cubit = context.read<EditAdminCubit>();

        return AppButton(
          title: adminId == null ? AdminTxtConst.save : AdminTxtConst.update,
          loading: isLoading,
          disableTouchWhenLoading: true,
          onPressed: () => cubit.submitAdminForm(adminId: adminId),
        );
      },
    );
  }

  void _handleListener(BuildContext context, EditAdminState state) {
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
