class Transactions {
  final String transactionId;
  final String transactionType;
  final String amount;
  final DateTime date;
  final String description;

  Transactions({
    required this.transactionId,
    required this.transactionType,
    required this.amount,
    required this.date,
    required this.description,
  });

  factory Transactions.fromJson(Map<String, dynamic> json) {
    return Transactions(
      transactionId: json['transaction_id'] as String,
      transactionType: json['transaction_type'] as String,
      amount: json['amount'] as String,
      date: DateTime.parse(json['created_at'] as String),
      description: json['description'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'transaction_id': transactionId,
      'transaction_type': transactionType,
      'amount': amount,
      'date': date.toIso8601String(),
      'description': description,
    };
  }
}
