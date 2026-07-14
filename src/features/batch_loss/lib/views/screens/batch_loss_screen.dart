import 'package:flutter/material.dart';

import 'package:app_style/app_style.dart';
import 'package:batch_loss/views/widgets/create_batch_loss_float_btn.dart';

import 'package:batch_loss/views/widgets/batch_loss_app_bar.dart';

import 'package:batch_loss/views/widgets/batch_loss_list_loader.dart';

class BatchLossScreen extends StatelessWidget {
  const BatchLossScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const BatchLossAppBar(),
      body: Padding(
        padding: PaddingConstants.appScreenPadding,
        child: const BatchLossListLoader(),
      ),
      floatingActionButton: const CreateBatchLossFloatBtn(),
    );
  }
}
