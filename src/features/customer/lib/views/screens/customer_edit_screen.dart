import 'package:builder_state/widget_initializer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:customer/view_models/edit_customer_cubit/edit_customer_cubit.dart';
import 'package:customer/view_models/customer_selection_cubit/customer_selection_cubit.dart';
import 'package:customer/domain/entities/customer_entity.dart';
import 'package:customer/views/widgets/customer_edit_form.dart';

class CustomerEditScreen extends StatelessWidget {
  const CustomerEditScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CustomerSelectionCubit, CustomerSelectionState>(
      builder: (context, state) {
        final CustomerEntity? customer = _getSelectedCustomer(state);

        return WidgetInitializer<CustomerEntity?>(
          args: customer,
          onInit: (entity) =>
              context.read<EditCustomerCubit>().initialize(entity),
          // Customer Edit Form to Add or Update Customer Info
          child: CustomerEditForm(customer: customer),
        );
      },
    );
  }

  CustomerEntity? _getSelectedCustomer(CustomerSelectionState state) {
    return state is CustomerSelected ? state.customerEntity : null;
  }
}
