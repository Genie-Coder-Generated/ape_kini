import 'package:flutter/material.dart';
import 'package:product_category/views/widgets/product_category_list_save_request_form.dart';
import 'package:reusable_icon/reusable_icon.dart';
import 'package:reusable_bottom_sheet/reusable_bottom_sheet.dart';

class ProductCategoryCreateActionBtn extends StatelessWidget {
  const ProductCategoryCreateActionBtn({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: AppIconBtn(
        onPressed: () => AdaptiveBottomSheet<void>(
          context: context,
          title: 'Save Fake ProductCategory List',
          child: const ProductCategoryListSaveRequestForm(),
        ).show(),
      ),
    );
  }
}
