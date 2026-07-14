import 'package:flutter/material.dart';

import 'package:app_style/app_style.dart';
import 'package:delivery/views/widgets/create_delivery_float_btn.dart';

import 'package:delivery/views/widgets/delivery_details_app_bar.dart';

import 'package:delivery/views/widgets/build_delivery_details.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:delivery/view_models/delivery_selection_cubit/delivery_selection_cubit.dart';

class DeliveryDetailsScreen extends StatelessWidget {
  const DeliveryDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      onPopInvokedWithResult: (_, _) =>
          context.read<DeliverySelectionCubit>().unSelectDelivery(),
      child: Scaffold(
        appBar: const DeliveryDetailsAppBar(),
        body: Padding(
          padding: PaddingConstants.appScreenPadding,
          child: const BuildDeliveryDetails(),
        ),
        floatingActionButton: const CreateDeliveryFloatBtn(),
      ),
    );
  }
}
