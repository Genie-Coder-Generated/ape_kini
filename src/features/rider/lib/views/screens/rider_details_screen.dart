import 'package:flutter/material.dart';

import 'package:app_style/app_style.dart';
import 'package:rider/views/widgets/create_rider_float_btn.dart';

import 'package:rider/views/widgets/rider_details_app_bar.dart';

import 'package:rider/views/widgets/build_rider_details.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rider/view_models/rider_selection_cubit/rider_selection_cubit.dart';

class RiderDetailsScreen extends StatelessWidget {
  const RiderDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      onPopInvokedWithResult: (_, _) =>
          context.read<RiderSelectionCubit>().unSelectRider(),
      child: Scaffold(
        appBar: const RiderDetailsAppBar(),
        body: Padding(
          padding: PaddingConstants.appScreenPadding,
          child: const BuildRiderDetails(),
        ),
        floatingActionButton: const CreateRiderFloatBtn(),
      ),
    );
  }
}
