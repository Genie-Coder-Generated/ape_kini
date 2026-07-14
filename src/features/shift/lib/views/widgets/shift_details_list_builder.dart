import 'package:flutter/material.dart';
import 'package:shift/domain/entities/shift_entity.dart';
import 'package:shift/views/widgets/shift_details_list_item.dart';
import 'package:reusable_list_view/reusable_list_view.dart';

class ShiftDetailsListBuilder extends StatelessWidget {
  const ShiftDetailsListBuilder({super.key, required this.shifts});

  final List<ShiftEntity> shifts;

  @override
  Widget build(BuildContext context) {
    return AppSingleChildScrollViewWithScrollController<ShiftEntity>(
      child: Column(
        children: shifts
            .map((ShiftEntity shift) => ShiftDetailsListItem(shift: shift))
            .toList(),
      ),
    );
  }
}
