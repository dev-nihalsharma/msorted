import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:msorted/msorted/models/transactions_model.dart';

class TransactionsCubit extends Cubit<List<Transactions>> {
  TransactionsCubit() : super([]);

  void setTransactions(List<Transactions> transactions) {
    emit(transactions);
  }

  void addTransaction(Transactions transaction) {
    final updatedTransactions = List<Transactions>.from(state)..add(transaction);
    emit(updatedTransactions);
  }

  void removeTransaction(String transactionId) {
    final updatedTransactions = state.where((tx) => tx.transactionId != transactionId).toList();
    emit(updatedTransactions);
  }
}
