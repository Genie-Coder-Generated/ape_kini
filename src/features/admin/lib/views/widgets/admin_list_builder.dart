import 'package:flutter/material.dart';
import 'package:admin/domain/entities/admin_entity.dart';
import 'package:reusable_list_view/reusable_list_view.dart';
import 'package:admin/views/widgets/admin_list_item.dart';

class AdminListBuilder extends StatelessWidget {
  const AdminListBuilder({super.key, required this.admins});

  final List<AdminEntity> admins;

  @override
  Widget build(BuildContext context) {
    return AppListViewBuilder<AdminEntity>(
      listData: admins,
      child: (AdminEntity admin) => AdminListItem(admin: admin),
    );
  }
}
