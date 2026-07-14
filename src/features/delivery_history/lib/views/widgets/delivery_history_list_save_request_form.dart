import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:delivery_history/assets/mock_data/fake_delivery_history_data.dart';
import 'package:delivery_history/view_models/save_delivery_history_list_cubit/save_delivery_history_list_cubit.dart';
import 'package:app_style/app_style.dart';
import 'package:reusable_button/reusable_button.dart';

class DeliveryHistoryListSaveRequestForm extends StatelessWidget {
  const DeliveryHistoryListSaveRequestForm({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: AppButton(
        title: 'Save',
        onPressed: () => context
            .read<SaveDeliveryHistoryListCubit>()
            .saveDeliveryHistories(deliveryHistories: fakeDeliveryHistories),
      ),
    );
  }
}
