class Bills {
  final int id;
  String operatorId;
  String utilityAccNo;
  String customerName;
  String customerContact;
  String amount;
  DateTime dueDate;
  String billerName;

  Bills({
    required this.id,
    required this.operatorId,
    required this.utilityAccNo,
    required this.customerName,
    required this.customerContact,
    required this.amount,
    required this.dueDate,
    required this.billerName,
  });

  factory Bills.fromJson(Map<String, dynamic> json) {
    return Bills(
      id: json['id'] as int,
      operatorId: json['operator_id'] as String,
      utilityAccNo: json['utility_acc_no'] as String,
      customerName: json['customer_name'] as String,
      customerContact: json['customer_contact'] as String,
      amount: json['amount'] as String,
      dueDate: DateTime.parse(json['due_date'] as String),
      billerName: json['biller_name'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'operator_id': operatorId,
      'utility_acc_no': utilityAccNo,
      'customer_name': customerName,
      'customer_contact': customerContact,
      'amount': amount,
      'due_date': dueDate.toIso8601String(),
      'biller_name': billerName,
    };
  }
}

class BillOperator {
  final String operatorName;
  final String operatorId;
  final String billCategory;
  final String billCategoryId;
  final String utilityAccNo;
  final String phoneNumber;
  final String registeredName;

  BillOperator({
    required this.operatorName,
    required this.billCategory,
    required this.billCategoryId,
    required this.operatorId,
    required this.utilityAccNo,
    required this.phoneNumber,
    required this.registeredName,
  });

  Map<String, dynamic> toJson() => {
        'operatorName': operatorName,
        'operatorId': operatorId,
        'utilityAccNo': utilityAccNo,
        'phoneNumber': phoneNumber,
        'registeredName': registeredName,
      };

  factory BillOperator.fromJson(Map<String, dynamic> json) => BillOperator(
        operatorName: json['operatorName'],
        billCategory: json['billCategory'],
        billCategoryId: json['billCategoryId'],
        operatorId: json['operatorId'],
        utilityAccNo: json['utilityAccNo'],
        phoneNumber: json['phoneNumber'],
        registeredName: json['registeredName'],
      );
}
