import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:delivery_address/assets/mock_data/fake_delivery_address_data.dart';
import 'package:delivery_address/view_models/save_delivery_address_list_cubit/save_delivery_address_list_cubit.dart';
import 'package:app_style/app_style.dart';
import 'package:reusable_button/reusable_button.dart';

class DeliveryAddressListSaveRequestForm extends StatelessWidget {
  const DeliveryAddressListSaveRequestForm({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: AppButton(
        title: 'Save',
        onPressed: () => context
            .read<SaveDeliveryAddressListCubit>()
            .saveDeliveryAddresss(deliveryAddresss: fakeDeliveryAddresss),
      ),
    );
  }
}
