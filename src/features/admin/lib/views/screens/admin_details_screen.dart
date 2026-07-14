import 'package:flutter/material.dart';

import 'package:app_style/app_style.dart';
import 'package:admin/views/widgets/create_admin_float_btn.dart';

import 'package:admin/views/widgets/admin_details_app_bar.dart';

import 'package:admin/views/widgets/build_admin_details.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:admin/view_models/admin_selection_cubit/admin_selection_cubit.dart';

class AdminDetailsScreen extends StatelessWidget {
  const AdminDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      onPopInvokedWithResult: (_, _) =>
          context.read<AdminSelectionCubit>().unSelectAdmin(),
      child: Scaffold(
        appBar: const AdminDetailsAppBar(),
        body: Padding(
          padding: PaddingConstants.appScreenPadding,
          child: const BuildAdminDetails(),
        ),
        floatingActionButton: const CreateAdminFloatBtn(),
      ),
    );
  }
}
