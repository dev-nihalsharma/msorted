class TransactionRecord {
  double time;
  double amount;

  TransactionRecord({required this.time, required this.amount});

  factory TransactionRecord.fromJson(Map<String, dynamic> json) {
    return TransactionRecord(
      time: json['time'].toDouble(),
      amount: json['amount'].toDouble(),
    );
  }
  Map<String, dynamic> toJson() {
    return {
      'time': time,
      'amount': amount,
    };
  }
}
