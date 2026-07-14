import 'package:flutter/material.dart';

import 'package:app_style/app_style.dart';
import 'package:unit/views/widgets/create_unit_float_btn.dart';

import 'package:unit/views/widgets/unit_app_bar.dart';

import 'package:unit/views/widgets/unit_list_loader.dart';

class UnitScreen extends StatelessWidget {
  const UnitScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const UnitAppBar(),
      body: Padding(
        padding: PaddingConstants.appScreenPadding,
        child: const UnitListLoader(),
      ),
      floatingActionButton: const CreateUnitFloatBtn(),
    );
  }
}
