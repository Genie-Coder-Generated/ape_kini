import 'package:flutter/material.dart';

import 'package:app_style/app_style.dart';
import 'package:admin/views/widgets/create_admin_float_btn.dart';

import 'package:admin/views/widgets/admin_app_bar.dart';

import 'package:admin/views/widgets/admin_list_loader.dart';

class AdminScreen extends StatelessWidget {
  const AdminScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AdminAppBar(),
      body: Padding(
        padding: PaddingConstants.appScreenPadding,
        child: const AdminListLoader(),
      ),
      floatingActionButton: const CreateAdminFloatBtn(),
    );
  }
}
