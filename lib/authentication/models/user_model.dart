class User {
  final int id;
  String email;
  String firstName;
  String lastName;
  String mobile;
  String totalBalance;
  String spendAvailable;
  bool isPartner;

  User(
      {required this.id,
      required this.email,
      required this.firstName,
      required this.lastName,
      required this.mobile,
      required this.totalBalance,
      required this.spendAvailable,
      required this.isPartner});

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'] as int,
      email: json['email'] as String,
      firstName: json['first_name'] as String,
      lastName: json['last_name'] as String,
      mobile: json['mobile'] as String,
      totalBalance: json['total_balance'] as String,
      spendAvailable: json['spend_available'] as String,
      isPartner: json['is_partner'] as bool,
    );
  }
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'email': email,
      'first_name': firstName,
      'last_name': lastName,
      'mobile': mobile,
      'total_balance': totalBalance,
      'spend_available': spendAvailable,
      'is_partner': isPartner,
    };
  }
}
