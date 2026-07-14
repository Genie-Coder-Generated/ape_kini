import 'package:flutter/material.dart';

import 'package:app_style/app_style.dart';
import 'package:delivery_history/views/widgets/create_delivery_history_float_btn.dart';

import 'package:delivery_history/views/widgets/delivery_history_details_app_bar.dart';

import 'package:delivery_history/views/widgets/build_delivery_history_details.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:delivery_history/view_models/delivery_history_selection_cubit/delivery_history_selection_cubit.dart';

class DeliveryHistoryDetailsScreen extends StatelessWidget {
  const DeliveryHistoryDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      onPopInvokedWithResult: (_, _) => context
          .read<DeliveryHistorySelectionCubit>()
          .unSelectDeliveryHistory(),
      child: Scaffold(
        appBar: const DeliveryHistoryDetailsAppBar(),
        body: Padding(
          padding: PaddingConstants.appScreenPadding,
          child: const BuildDeliveryHistoryDetails(),
        ),
        floatingActionButton: const CreateDeliveryHistoryFloatBtn(),
      ),
    );
  }
}
