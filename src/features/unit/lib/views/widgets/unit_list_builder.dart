import 'package:flutter/material.dart';
import 'package:unit/domain/entities/unit_entity.dart';
import 'package:reusable_list_view/reusable_list_view.dart';
import 'package:unit/views/widgets/unit_list_item.dart';

class UnitListBuilder extends StatelessWidget {
  const UnitListBuilder({super.key, required this.units});

  final List<UnitEntity> units;

  @override
  Widget build(BuildContext context) {
    return AppListViewBuilder<UnitEntity>(
      listData: units,
      child: (UnitEntity unit) => UnitListItem(unit: unit),
    );
  }
}
