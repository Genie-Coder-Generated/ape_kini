import 'package:flutter/material.dart';

import 'package:app_style/app_style.dart';
import 'package:due/views/widgets/create_due_float_btn.dart';

import 'package:due/views/widgets/due_app_bar.dart';

import 'package:due/views/widgets/due_list_loader.dart';

class DueScreen extends StatelessWidget {
  const DueScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: PaddingConstants.appScreenPadding,
        child: const DueListLoader(),
      ),
      floatingActionButton: const CreateDueFloatBtn(),
    );
  }
}
