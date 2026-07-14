import 'package:flutter/material.dart';

import 'package:app_style/app_style.dart';
import 'package:shift/views/widgets/create_shift_float_btn.dart';

import 'package:shift/views/widgets/shift_app_bar.dart';

import 'package:shift/views/widgets/shift_list_loader.dart';

class ShiftScreen extends StatelessWidget {
  const ShiftScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const ShiftAppBar(),
      body: Padding(
        padding: PaddingConstants.appScreenPadding,
        child: const ShiftListLoader(),
      ),
      floatingActionButton: const CreateShiftFloatBtn(),
    );
  }
}
