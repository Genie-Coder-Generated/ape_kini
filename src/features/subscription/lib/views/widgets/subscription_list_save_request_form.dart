import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:subscription/assets/mock_data/fake_subscription_data.dart';
import 'package:subscription/view_models/save_subscription_list_cubit/save_subscription_list_cubit.dart';
import 'package:app_style/app_style.dart';
import 'package:reusable_button/reusable_button.dart';

class SubscriptionListSaveRequestForm extends StatelessWidget {
  const SubscriptionListSaveRequestForm({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: AppButton(
        title: 'Save',
        onPressed: () => context
            .read<SaveSubscriptionListCubit>()
            .saveSubscriptions(subscriptions: fakeSubscriptions),
      ),
    );
  }
}
