import 'package:flutter/material.dart';
import 'package:batch/domain/entities/batch_entity.dart';
import 'package:reusable_list_view/reusable_list_view.dart';
import 'package:batch/views/widgets/batch_list_item.dart';

class BatchListBuilder extends StatelessWidget {
  const BatchListBuilder({super.key, required this.batchs});

  final List<BatchEntity> batchs;

  @override
  Widget build(BuildContext context) {
    return AppListViewBuilder<BatchEntity>(
      listData: batchs,
      child: (BatchEntity batch) => BatchListItem(batch: batch),
    );
  }
}
