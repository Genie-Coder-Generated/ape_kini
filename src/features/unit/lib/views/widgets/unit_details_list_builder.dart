import 'package:flutter/material.dart';
import 'package:unit/domain/entities/unit_entity.dart';
import 'package:unit/views/widgets/unit_details_list_item.dart';
import 'package:reusable_list_view/reusable_list_view.dart';

class UnitDetailsListBuilder extends StatelessWidget {
  const UnitDetailsListBuilder({super.key, required this.units});

  final List<UnitEntity> units;

  @override
  Widget build(BuildContext context) {
    return AppSingleChildScrollViewWithScrollController<UnitEntity>(
      child: Column(
        children: units
            .map((UnitEntity unit) => UnitDetailsListItem(unit: unit))
            .toList(),
      ),
    );
  }
}
