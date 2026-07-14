import 'package:flutter/material.dart';
import 'package:rider/domain/entities/rider_entity.dart';
import 'package:reusable_list_view/reusable_list_view.dart';
import 'package:rider/views/widgets/rider_list_item.dart';

class RiderListBuilder extends StatelessWidget {
  const RiderListBuilder({super.key, required this.riders});

  final List<RiderEntity> riders;

  @override
  Widget build(BuildContext context) {
    return AppListViewBuilder<RiderEntity>(
      listData: riders,
      child: (RiderEntity rider) => RiderListItem(rider: rider),
    );
  }
}
