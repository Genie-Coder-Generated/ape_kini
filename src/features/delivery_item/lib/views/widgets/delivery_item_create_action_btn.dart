import 'package:flutter/material.dart';
import 'package:delivery_item/views/widgets/delivery_item_list_save_request_form.dart';
import 'package:reusable_icon/reusable_icon.dart';
import 'package:reusable_bottom_sheet/reusable_bottom_sheet.dart';

class DeliveryItemCreateActionBtn extends StatelessWidget {
  const DeliveryItemCreateActionBtn({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: AppIconBtn(
        onPressed: () => AdaptiveBottomSheet<void>(
          context: context,
          title: 'Save Fake DeliveryItem List',
          child: const DeliveryItemListSaveRequestForm(),
        ).show(),
      ),
    );
  }
}
