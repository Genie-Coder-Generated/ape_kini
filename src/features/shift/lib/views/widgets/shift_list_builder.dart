import 'package:flutter/material.dart';
import 'package:shift/domain/entities/shift_entity.dart';
import 'package:reusable_list_view/reusable_list_view.dart';
import 'package:shift/views/widgets/shift_list_item.dart';

class ShiftListBuilder extends StatelessWidget {
  const ShiftListBuilder({super.key, required this.shifts});

  final List<ShiftEntity> shifts;

  @override
  Widget build(BuildContext context) {
    return AppListViewBuilder<ShiftEntity>(
      listData: shifts,
      child: (ShiftEntity shift) => ShiftListItem(shift: shift),
    );
  }
}
