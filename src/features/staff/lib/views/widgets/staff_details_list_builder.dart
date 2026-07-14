import 'package:flutter/material.dart';
import 'package:staff/domain/entities/staff_entity.dart';
import 'package:staff/views/widgets/staff_details_list_item.dart';
import 'package:reusable_list_view/reusable_list_view.dart';

class StaffDetailsListBuilder extends StatelessWidget {
  const StaffDetailsListBuilder({super.key, required this.staffs});

  final List<StaffEntity> staffs;

  @override
  Widget build(BuildContext context) {
    return AppSingleChildScrollViewWithScrollController<StaffEntity>(
      child: Column(
        children: staffs
            .map((StaffEntity staff) => StaffDetailsListItem(staff: staff))
            .toList(),
      ),
    );
  }
}
