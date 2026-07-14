import 'package:flutter/material.dart';
import 'package:withdrawal_request/views/widgets/withdrawal_request_list_save_request_form.dart';
import 'package:reusable_icon/reusable_icon.dart';
import 'package:reusable_bottom_sheet/reusable_bottom_sheet.dart';

class WithdrawalRequestCreateActionBtn extends StatelessWidget {
  const WithdrawalRequestCreateActionBtn({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: AppIconBtn(
        onPressed: () => AdaptiveBottomSheet<void>(
          context: context,
          title: 'Save Fake WithdrawalRequest List',
          child: const WithdrawalRequestListSaveRequestForm(),
        ).show(),
      ),
    );
  }
}
