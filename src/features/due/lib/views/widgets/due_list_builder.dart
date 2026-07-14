import 'package:flutter/material.dart';
import 'package:due/domain/entities/due_entity.dart';
import 'package:reusable_list_view/reusable_list_view.dart';
import 'package:due/views/widgets/due_list_item.dart';

class DueListBuilder extends StatelessWidget {
  const DueListBuilder({super.key, required this.dues});

  final List<DueEntity> dues;

  @override
  Widget build(BuildContext context) {
    return AppListViewBuilder<DueEntity>(
      listData: dues,
      child: (DueEntity due) => DueListItem(due: due),
    );
  }
}
