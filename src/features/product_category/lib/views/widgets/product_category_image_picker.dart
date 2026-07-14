import 'package:flutter/material.dart';
import 'package:image_picker_adapter/image_picker_adapter.dart';

class ProductCategoryImagePicker extends StatelessWidget {
  const ProductCategoryImagePicker({super.key, this.imgUrl, this.onChanged});

  final String? imgUrl;
  final void Function(XFile? file)? onChanged;

  @override
  Widget build(BuildContext context) {
    return AvatarImagePicker(imageSource: imgUrl, onChanged: onChanged);
  }
}
