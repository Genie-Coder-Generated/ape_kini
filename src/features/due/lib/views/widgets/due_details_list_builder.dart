import 'package:flutter/material.dart';
import 'package:due/domain/entities/due_entity.dart';
import 'package:due/views/widgets/due_details_list_item.dart';
import 'package:reusable_list_view/reusable_list_view.dart';

class DueDetailsListBuilder extends StatelessWidget {
  const DueDetailsListBuilder({super.key, required this.dues});

  final List<DueEntity> dues;

  @override
  Widget build(BuildContext context) {
    return AppSingleChildScrollViewWithScrollController<DueEntity>(
      child: Column(
        children:
            dues.map((DueEntity due) => DueDetailsListItem(due: due)).toList(),
      ),
    );
  }
}
