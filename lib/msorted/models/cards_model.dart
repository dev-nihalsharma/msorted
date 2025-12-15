class Cards {
  final int id;
  final String cardName;
  final String cardNumber;
  final String cardType;
  final String cardLimit;
  final DateTime expiryDate;
  final String cvv;

  Cards({
    required this.id,
    required this.cardName,
    required this.cardNumber,
    required this.cardType,
    required this.cardLimit,
    required this.expiryDate,
    required this.cvv,
  });

  factory Cards.fromJson(Map<String, dynamic> json) {
    return Cards(
      id: json['id'],
      cardName: json['cardName'],
      cardNumber: json['cardNumber'],
      cardType: json['cardType'],
      cardLimit: json['cardLimit'],
      expiryDate: DateTime.parse(json['expiryDate']),
      cvv: json['cvv'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'cardName': cardName,
      'cardNumber': cardNumber,
      'cardType': cardType,
      'cardLimit': cardLimit,
      'expiryDate': expiryDate.toIso8601String(),
      'cvv': cvv,
    };
  }
}
