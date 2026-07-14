import 'package:flutter/material.dart';
import 'package:product_sub_category/views/widgets/product_sub_category_list_save_request_form.dart';
import 'package:reusable_icon/reusable_icon.dart';
import 'package:reusable_bottom_sheet/reusable_bottom_sheet.dart';

class ProductSubCategoryCreateActionBtn extends StatelessWidget {
  const ProductSubCategoryCreateActionBtn({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: AppIconBtn(
        onPressed: () => AdaptiveBottomSheet<void>(
          context: context,
          title: 'Save Fake ProductSubCategory List',
          child: const ProductSubCategoryListSaveRequestForm(),
        ).show(),
      ),
    );
  }
}
