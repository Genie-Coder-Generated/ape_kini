import 'package:flutter/material.dart';

import 'package:app_style/app_style.dart';
import 'package:branch/views/widgets/create_branch_float_btn.dart';

import 'package:branch/views/widgets/branch_app_bar.dart';

import 'package:branch/views/widgets/branch_list_loader.dart';

class BranchScreen extends StatelessWidget {
  const BranchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const BranchAppBar(),
      body: Padding(
        padding: PaddingConstants.appScreenPadding,
        child: const BranchListLoader(),
      ),
      floatingActionButton: const CreateBranchFloatBtn(),
    );
  }
}
