import 'package:flutter/material.dart';
import 'package:delivery_address/views/screens/delivery_address_edit_screen.dart';
import 'package:reusable_bottom_sheet/reusable_bottom_sheet.dart';
import 'package:app_float_button/app_float_button.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:delivery_address/view_models/edit_delivery_address_cubit/edit_delivery_address_cubit.dart';

class CreateDeliveryAddressFloatBtn extends StatelessWidget {
  const CreateDeliveryAddressFloatBtn({super.key});

  @override
  Widget build(BuildContext context) {
    return AppFloatingActionBtn(
      tag: 'createDeliveryAddressHeroTag',
      onPressed: () => AdaptiveBottomSheet<void>(
        context: context,
        child: const DeliveryAddressEditScreen(),
        onWillPop: () => context.read<EditDeliveryAddressCubit>().clear(),
      ).show(),
    );
  }
}
