import 'package:flutter/material.dart';

import 'package:app_style/app_style.dart';
import 'package:batch/views/widgets/create_batch_float_btn.dart';

import 'package:batch/views/widgets/batch_app_bar.dart';

import 'package:batch/views/widgets/batch_list_loader.dart';

class BatchScreen extends StatelessWidget {
  const BatchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const BatchAppBar(),
      body: Padding(
        padding: PaddingConstants.appScreenPadding,
        child: const BatchListLoader(),
      ),
      floatingActionButton: const CreateBatchFloatBtn(),
    );
  }
}
