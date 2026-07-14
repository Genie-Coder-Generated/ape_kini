import 'package:flutter/material.dart';

import 'package:app_style/app_style.dart';
import 'package:delivery_item/views/widgets/create_delivery_item_float_btn.dart';

import 'package:delivery_item/views/widgets/delivery_item_details_app_bar.dart';

import 'package:delivery_item/views/widgets/build_delivery_item_details.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:delivery_item/view_models/delivery_item_selection_cubit/delivery_item_selection_cubit.dart';

class DeliveryItemDetailsScreen extends StatelessWidget {
  const DeliveryItemDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      onPopInvokedWithResult: (_, _) =>
          context.read<DeliveryItemSelectionCubit>().unSelectDeliveryItem(),
      child: Scaffold(
        appBar: const DeliveryItemDetailsAppBar(),
        body: Padding(
          padding: PaddingConstants.appScreenPadding,
          child: const BuildDeliveryItemDetails(),
        ),
        floatingActionButton: const CreateDeliveryItemFloatBtn(),
      ),
    );
  }
}
