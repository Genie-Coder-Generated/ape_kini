import 'package:flutter/material.dart';
import 'package:batch/domain/entities/batch_entity.dart';
import 'package:batch/views/widgets/batch_details_list_item.dart';
import 'package:reusable_list_view/reusable_list_view.dart';

class BatchDetailsListBuilder extends StatelessWidget {
  const BatchDetailsListBuilder({super.key, required this.batchs});

  final List<BatchEntity> batchs;

  @override
  Widget build(BuildContext context) {
    return AppSingleChildScrollViewWithScrollController<BatchEntity>(
      child: Column(
        children: batchs
            .map((BatchEntity batch) => BatchDetailsListItem(batch: batch))
            .toList(),
      ),
    );
  }
}
