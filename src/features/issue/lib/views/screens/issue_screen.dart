import 'package:flutter/material.dart';

import 'package:app_style/app_style.dart';
import 'package:issue/views/widgets/create_issue_float_btn.dart';

import 'package:issue/views/widgets/issue_app_bar.dart';

import 'package:issue/views/widgets/issue_list_loader.dart';

class IssueScreen extends StatelessWidget {
  const IssueScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const IssueAppBar(),
      body: Padding(
        padding: PaddingConstants.appScreenPadding,
        child: const IssueListLoader(),
      ),
      floatingActionButton: const CreateIssueFloatBtn(),
    );
  }
}
