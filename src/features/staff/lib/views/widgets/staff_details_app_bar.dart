import 'package:app_constants/constants/image_path_const.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:staff/staff.dart';
import 'package:reusable_app_bar/reusable_app_bar.dart';

class StaffDetailsAppBar extends StatelessWidget
    implements PreferredSizeWidget {
  const StaffDetailsAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<StaffSelectionCubit, StaffSelectionState>(
      builder: (context, selectionState) {
        final StaffEntity? staff =
            selectionState is StaffSelected ? selectionState.staffEntity : null;

        return TitleSubTitleProfileAppBar();
      },
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
