import 'package:flutter/material.dart';
import 'package:image_picker_adapter/image_picker_adapter.dart';
import 'package:reusable_editor/reusable_editor.dart';

class ShopProfileMultiImagePicker extends StatelessWidget {
  const ShopProfileMultiImagePicker({
    super.key,
    this.imgUrls,
    required this.cubits,
  });

  final List<String>? imgUrls;
  final List<ImageFieldCubit> cubits;

  @override
  Widget build(BuildContext context) {
    return GalleryImagePicker(
      headerText: "Upload ShopProfile Images",
      placeholderText: "Add Images",
      onChanged: (List<XFile> pickedFiles) {
        cubits.clear();

        for (final file in pickedFiles) {
          final individualCubit = ImageFieldCubit();
          individualCubit.selectImage(file);
          cubits.add(individualCubit);
        }
      },
    );
  }
}
