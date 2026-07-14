import 'package:flutter/material.dart';
import 'package:admin/domain/entities/admin_entity.dart';
import 'package:admin/views/widgets/admin_details_list_item.dart';
import 'package:reusable_list_view/reusable_list_view.dart';

class AdminDetailsListBuilder extends StatelessWidget {
  const AdminDetailsListBuilder({super.key, required this.admins});

  final List<AdminEntity> admins;

  @override
  Widget build(BuildContext context) {
    return AppSingleChildScrollViewWithScrollController<AdminEntity>(
      child: Column(
        children: admins
            .map((AdminEntity admin) => AdminDetailsListItem(admin: admin))
            .toList(),
      ),
    );
  }
}
