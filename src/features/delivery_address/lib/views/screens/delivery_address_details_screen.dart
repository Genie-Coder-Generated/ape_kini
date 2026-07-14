import 'package:flutter/material.dart';

import 'package:app_style/app_style.dart';
import 'package:delivery_address/views/widgets/create_delivery_address_float_btn.dart';

import 'package:delivery_address/views/widgets/delivery_address_details_app_bar.dart';

import 'package:delivery_address/views/widgets/build_delivery_address_details.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:delivery_address/view_models/delivery_address_selection_cubit/delivery_address_selection_cubit.dart';

class DeliveryAddressDetailsScreen extends StatelessWidget {
  const DeliveryAddressDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      onPopInvokedWithResult: (_, _) => context
          .read<DeliveryAddressSelectionCubit>()
          .unSelectDeliveryAddress(),
      child: Scaffold(
        appBar: const DeliveryAddressDetailsAppBar(),
        body: Padding(
          padding: PaddingConstants.appScreenPadding,
          child: const BuildDeliveryAddressDetails(),
        ),
        floatingActionButton: const CreateDeliveryAddressFloatBtn(),
      ),
    );
  }
}
