import 'package:app_constants/constants/image_path_const.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:customer/customer.dart';
import 'package:reusable_app_bar/reusable_app_bar.dart';

class CustomerDetailsAppBar extends StatelessWidget
    implements PreferredSizeWidget {
  const CustomerDetailsAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CustomerSelectionCubit, CustomerSelectionState>(
      builder: (context, selectionState) {
        final CustomerEntity? customer = selectionState is CustomerSelected
            ? selectionState.customerEntity
            : null;

        return TitleSubTitleProfileAppBar();
      },
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
