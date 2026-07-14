import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:loading_builder/build_loading.dart';
import 'package:selling_unit_revenue/domain/entities/selling_unit_revenue_entity.dart';
import 'package:selling_unit_revenue/view_models/selling_unit_revenue_list_cubit/selling_unit_revenue_list_cubit.dart';
import 'package:selling_unit_revenue/views/widgets/selling_unit_revenue_details_list_builder.dart';
import 'package:state_msg_builder/state_msg_builder.dart';

class SellingUnitRevenueDetailsListLoader extends StatelessWidget {
  const SellingUnitRevenueDetailsListLoader({super.key});

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: () => context
          .read<SellingUnitRevenueListCubit>()
          .loadAllSellingUnitRevenues(),
      child:
          BlocBuilder<SellingUnitRevenueListCubit, SellingUnitRevenueListState>(
              bloc: context.read<SellingUnitRevenueListCubit>()
                ..loadAllSellingUnitRevenues(),
              buildWhen: (previous, current) => previous != current,
              builder: (context, state) {
                if (state is SellingUnitRevenueListLoaded) {
                  final List<SellingUnitRevenueEntity> sellingUnitRevenues =
                      state.sellingUnitRevenueList;
                  debugPrint(
                      'SellingUnitRevenueList | sellingUnitRevenues length: ${sellingUnitRevenues.length}');

                  return SellingUnitRevenueDetailsListBuilder(
                      sellingUnitRevenues: sellingUnitRevenues);
                } else if (state is SellingUnitRevenueListLoading) {
                  return const BuildLoading();
                } else if (state is SellingUnitRevenueListLoadingFailed) {
                  return ErrorMsgBuilder(title: state.message);
                } else {
                  return const StateMessageBuilder(
                      title: 'No SellingUnitRevenue Available.');
                }
              }),
    );
  }
}
