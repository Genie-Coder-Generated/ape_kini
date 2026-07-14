import 'package:flutter/material.dart';
import 'package:staff/domain/entities/staff_entity.dart';
import 'package:reusable_list_view/reusable_list_view.dart';
import 'package:staff/views/widgets/staff_list_item.dart';

class StaffListBuilder extends StatelessWidget {
  const StaffListBuilder({super.key, required this.staffs});

  final List<StaffEntity> staffs;

  @override
  Widget build(BuildContext context) {
    return AppListViewBuilder<StaffEntity>(
      listData: staffs,
      child: (StaffEntity staff) => StaffListItem(staff: staff),
    );
  }
}
