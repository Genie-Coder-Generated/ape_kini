import 'package:wishlist/constants/wishlist_txt_const.dart';
import 'package:wishlist/view_models/edit_wishlist_cubit/edit_wishlist_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:reusable_button/reusable_button.dart';
import 'package:submission_state/submission_state.dart';

class WishlistFormSubmitButton extends StatelessWidget {
  final String? wishlistId;

  const WishlistFormSubmitButton({super.key, required this.wishlistId});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<EditWishlistCubit, EditWishlistState>(
      listenWhen: (prev, curr) => prev.formStatus != curr.formStatus,
      listener: _handleListener,
      buildWhen: (prev, curr) => prev.formStatus != curr.formStatus,
      builder: (context, state) {
        final isLoading = state.formStatus is FormSubmitting;
        final cubit = context.read<EditWishlistCubit>();

        return AppButton(
          title: wishlistId == null
              ? WishlistTxtConst.save
              : WishlistTxtConst.update,
          loading: isLoading,
          disableTouchWhenLoading: true,
          onPressed: () => cubit.submitWishlistForm(wishlistId: wishlistId),
        );
      },
    );
  }

  void _handleListener(BuildContext context, EditWishlistState state) {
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
