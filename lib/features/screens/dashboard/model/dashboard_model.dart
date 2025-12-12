class OutstandingCustomerModel {
  String? customerId;
  String? customerName;
  int? daysOverdue;
  String? days0to60;
  String? above60Days;

  OutstandingCustomerModel({
    this.customerId,
    this.customerName,
    this.daysOverdue,
    this.days0to60,
    this.above60Days,
  });

  factory OutstandingCustomerModel.fromJson(Map<String, dynamic> json) {
    // helper to always convert to String
    String? _toString(dynamic value) {
      if (value == null) return null;
      return value.toString();
    }

    return OutstandingCustomerModel(
      customerId: json['CustomerID'] as String?,
      customerName: json['CustomerName'] as String?, // may be null in your response
      daysOverdue: json['Daysoverdue'] is int
          ? json['Daysoverdue'] as int
          : int.tryParse(json['Daysoverdue']?.toString() ?? '0'),
      days0to60: _toString(json['Days0to60']),
      above60Days: _toString(json['Above60Days']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'CustomerID': customerId,
      'CustomerName': customerName,
      'Daysoverdue': daysOverdue,
      'Days0to60': days0to60,
      'Above60Days': above60Days,
    };
  }
}
