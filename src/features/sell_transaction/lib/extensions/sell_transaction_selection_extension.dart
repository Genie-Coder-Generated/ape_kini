import 'package:sell_transaction/domain/entities/sell_transaction_entity.dart';
import 'package:sell_transaction/view_models/sell_transaction_selection_cubit/sell_transaction_selection_cubit.dart';

extension SellTransactionSelectionExtension on SellTransactionSelectionCubit {
  SellTransactionEntity? get selectedSellTransaction {
    final state = this.state;
    return state is SellTransactionSelected
        ? state.sellTransactionEntity
        : null;
  }
}
