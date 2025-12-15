import 'package:bloc/bloc.dart';
import 'package:msorted/msorted/models/bills_model.dart';

class BillsCubit extends Cubit<List<Bills>> {
  BillsCubit() : super([]);

  void setBill(List<Bills> bills) => emit(bills);
  void clearBill() => emit([
        Bills(
            id: 0,
            operatorId: '',
            utilityAccNo: '',
            customerName: '',
            customerContact: '',
            billerName: '',
            amount: '',
            dueDate: DateTime.now())
      ]);

  void updateBill(Bills bill) {
    final updatedBills = state.map((b) {
      if (b.id == bill.id) {
        // If the bill item exists, we update it
        return Bills(
          id: bill.id,
          operatorId: bill.operatorId,
          utilityAccNo: bill.utilityAccNo,
          customerName: bill.customerName,
          customerContact: bill.customerContact,
          billerName: bill.billerName,
          amount: bill.amount,
          dueDate: bill.dueDate,
        );
      }
      return b;
    }).toList();
    emit(updatedBills);
  }
}

class BillOperatorCubit extends Cubit<List<BillOperator>> {
  BillOperatorCubit() : super([]);

  void setBillOperators(List<BillOperator> operators) => emit(operators);
  void clearBillOperators() => emit([]);
}
