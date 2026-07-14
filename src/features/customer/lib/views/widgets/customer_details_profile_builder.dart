import 'package:app_constants/constants/image_path_const.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:customer/domain/entities/customer_entity.dart';
import 'package:customer/view_models/customer_selection_cubit/customer_selection_cubit.dart';
import 'package:app_style/app_style.dart';
import 'package:reusable_list_view/reusable_list_view.dart';

import 'package:reusable_app_bar/views/widgets/avatar_title_sub_title_builder.dart';

class CustomerDetailsProfileBuilder extends StatelessWidget {
  const CustomerDetailsProfileBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CustomerSelectionCubit, CustomerSelectionState>(
        builder: (context, selectionState) {
      final CustomerEntity? customer = selectionState is CustomerSelected
          ? selectionState.customerEntity
          : null;

      return ProfileHeader(
        avatarRadius: 25,
        titleTxtStyle: AppTextStyles.white16,
      );
    });
  }
}
