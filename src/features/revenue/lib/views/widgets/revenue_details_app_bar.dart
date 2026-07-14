import 'package:app_constants/constants/image_path_const.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:revenue/revenue.dart';
import 'package:reusable_app_bar/reusable_app_bar.dart';

class RevenueDetailsAppBar extends StatelessWidget
    implements PreferredSizeWidget {
  const RevenueDetailsAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<RevenueSelectionCubit, RevenueSelectionState>(
      builder: (context, selectionState) {
        final RevenueEntity? revenue = selectionState is RevenueSelected
            ? selectionState.revenueEntity
            : null;

        return TitleSubTitleProfileAppBar();
      },
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
