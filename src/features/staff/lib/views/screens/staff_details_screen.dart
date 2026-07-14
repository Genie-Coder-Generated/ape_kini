import 'package:flutter/material.dart';

import 'package:app_style/app_style.dart';
import 'package:staff/views/widgets/create_staff_float_btn.dart';

import 'package:staff/views/widgets/staff_details_app_bar.dart';

import 'package:staff/views/widgets/build_staff_details.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:staff/view_models/staff_selection_cubit/staff_selection_cubit.dart';

class StaffDetailsScreen extends StatelessWidget {
  const StaffDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      onPopInvokedWithResult: (_, _) =>
          context.read<StaffSelectionCubit>().unSelectStaff(),
      child: Scaffold(
        appBar: const StaffDetailsAppBar(),
        body: Padding(
          padding: PaddingConstants.appScreenPadding,
          child: const BuildStaffDetails(),
        ),
        floatingActionButton: const CreateStaffFloatBtn(),
      ),
    );
  }
}
