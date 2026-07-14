import 'package:favourite_shop/constants/favourite_shop_txt_const.dart';
import 'package:favourite_shop/view_models/edit_favourite_shop_cubit/edit_favourite_shop_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:reusable_button/reusable_button.dart';
import 'package:submission_state/submission_state.dart';

class FavouriteShopFormSubmitButton extends StatelessWidget {
  final String? favouriteShopId;

  const FavouriteShopFormSubmitButton(
      {super.key, required this.favouriteShopId});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<EditFavouriteShopCubit, EditFavouriteShopState>(
      listenWhen: (prev, curr) => prev.formStatus != curr.formStatus,
      listener: _handleListener,
      buildWhen: (prev, curr) => prev.formStatus != curr.formStatus,
      builder: (context, state) {
        final isLoading = state.formStatus is FormSubmitting;
        final cubit = context.read<EditFavouriteShopCubit>();

        return AppButton(
          title: favouriteShopId == null
              ? FavouriteShopTxtConst.save
              : FavouriteShopTxtConst.update,
          loading: isLoading,
          disableTouchWhenLoading: true,
          onPressed: () =>
              cubit.submitFavouriteShopForm(favouriteShopId: favouriteShopId),
        );
      },
    );
  }

  void _handleListener(BuildContext context, EditFavouriteShopState state) {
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
