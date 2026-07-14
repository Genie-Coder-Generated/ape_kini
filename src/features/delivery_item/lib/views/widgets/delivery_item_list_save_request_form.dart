import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:delivery_item/assets/mock_data/fake_delivery_item_data.dart';
import 'package:delivery_item/view_models/save_delivery_item_list_cubit/save_delivery_item_list_cubit.dart';
import 'package:app_style/app_style.dart';
import 'package:reusable_button/reusable_button.dart';

class DeliveryItemListSaveRequestForm extends StatelessWidget {
  const DeliveryItemListSaveRequestForm({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: AppButton(
        title: 'Save',
        onPressed: () => context
            .read<SaveDeliveryItemListCubit>()
            .saveDeliveryItems(deliveryItems: fakeDeliveryItems),
      ),
    );
  }
}
