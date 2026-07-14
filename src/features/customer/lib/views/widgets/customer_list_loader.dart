import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:loading_builder/build_loading.dart';
import 'package:customer/domain/entities/customer_entity.dart';
import 'package:customer/view_models/customer_list_cubit/customer_list_cubit.dart';
import 'package:customer/view_models/customer_search_cubit/customer_search_cubit.dart';
import 'package:customer/views/widgets/customer_list_builder.dart';
import 'package:state_msg_builder/state_msg_builder.dart';

class CustomerListLoader extends StatelessWidget {
  const CustomerListLoader({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CustomerSearchCubit, CustomerSearchState>(
      builder: (context, searchState) {
        // Check if there is an active search query
        if (searchState is CustomerSearchListLoaded &&
            searchState.customerSearchList.isNotEmpty) {
          return CustomerListBuilder(customers: searchState.customerSearchList);
        }
        return BlocBuilder<CustomerListCubit, CustomerListState>(
            bloc: context.read<CustomerListCubit>()..loadAllCustomers(),
            buildWhen: (previous, current) =>
                previous != current && current is CustomerListLoaded,
            builder: (context, state) {
              if (state is CustomerListLoaded) {
                final List<CustomerEntity> customers = state.customerList;
                debugPrint(
                    'CustomerList | customers length: ${customers.length}');

                return CustomerListBuilder(customers: customers);
              } else if (state is CustomerListLoading) {
                return const BuildLoading();
              } else if (state is CustomerListLoadingFailed) {
                return ErrorMsgBuilder(title: state.message);
              } else {
                return const StateMessageBuilder(
                    title: 'No Customer Available.');
              }
            });
      },
    );
  }
}
