import 'package:shop_profile/constants/shop_profile_txt_const.dart';
import 'package:shop_profile/view_models/edit_shop_profile_cubit/edit_shop_profile_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:reusable_button/reusable_button.dart';
import 'package:submission_state/submission_state.dart';

class ShopProfileFormSubmitButton extends StatelessWidget {
  final String? shopProfileId;

  const ShopProfileFormSubmitButton({super.key, required this.shopProfileId});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<EditShopProfileCubit, EditShopProfileState>(
      listenWhen: (prev, curr) => prev.formStatus != curr.formStatus,
      listener: _handleListener,
      buildWhen: (prev, curr) => prev.formStatus != curr.formStatus,
      builder: (context, state) {
        final isLoading = state.formStatus is FormSubmitting;
        final cubit = context.read<EditShopProfileCubit>();

        return AppButton(
          title: shopProfileId == null
              ? ShopProfileTxtConst.save
              : ShopProfileTxtConst.update,
          loading: isLoading,
          disableTouchWhenLoading: true,
          onPressed: () =>
              cubit.submitShopProfileForm(shopProfileId: shopProfileId),
        );
      },
    );
  }

  void _handleListener(BuildContext context, EditShopProfileState state) {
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
