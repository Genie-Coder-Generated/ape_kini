import 'package:flutter/material.dart';
import 'package:shop_category/views/widgets/shop_category_list_save_request_form.dart';
import 'package:reusable_icon/reusable_icon.dart';
import 'package:reusable_bottom_sheet/reusable_bottom_sheet.dart';

class ShopCategoryCreateActionBtn extends StatelessWidget {
  const ShopCategoryCreateActionBtn({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: AppIconBtn(
        onPressed: () => AdaptiveBottomSheet<void>(
          context: context,
          title: 'Save Fake ShopCategory List',
          child: const ShopCategoryListSaveRequestForm(),
        ).show(),
      ),
    );
  }
}
