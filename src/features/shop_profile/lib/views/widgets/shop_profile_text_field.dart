import 'package:flutter/material.dart';
import 'package:shop_profile/constants/shop_profile_txt_const.dart';
import 'package:reusable_editor/reusable_editor.dart';

class ShopProfileTextField extends StatelessWidget {
  const ShopProfileTextField({
    super.key,
    required this.fieldCubit,
    this.labelText,
    this.hintText,
    this.keyboardType,
    this.textInputAction,
  });

  final TextFieldCubit fieldCubit;
  final String? labelText;
  final String? hintText;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;

  @override
  Widget build(BuildContext context) {
    return AppTextField(
      bloc: fieldCubit,
      label: labelText,
      hintText: hintText,
      textInputAction: textInputAction ?? TextInputAction.next,
      keyboardType: keyboardType,
      borderRadius: 10,
      filled: true,
    );
  }
}
