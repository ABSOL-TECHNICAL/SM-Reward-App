class LoginModel {
  String? customer_id;
  String? customerName;
  String? emailId;
  String? phone;
  String? pan;
  String? registrationtype;
  String? gst;
  String? terms;
  String? townName;
  String? statename;
  String? districtname;
  String? city;
  String? address;
  String? zipcode;
  String? branch;
  String? salemannumber;
  String? branchlandline;
  String? edpnumber;

  LoginModel({
    this.customer_id,
    this.customerName,
    this.emailId,
    this.phone,
    this.pan,
    this.registrationtype,
    this.gst,
    this.terms,
    this.townName,
    this.statename,
    this.districtname,
    this.city,
    this.address,
    this.zipcode,
    this.branch,
    this.salemannumber,
    this.branchlandline,
    this.edpnumber,
  });

  factory LoginModel.fromJson(Map<String, dynamic> json) {
    return LoginModel(
      customer_id: json['customer_id']?.toString(),
      customerName: json['customerName'] as String?,
      emailId: json['emailId'] as String?,
      phone: json['phone'] as String?,
      pan: json['pan'] as String?,
      registrationtype: json['registrationtype'] as String?,
      gst: json['gst'] as String?,
      terms: json['terms'] as String?,
      townName: json['townName'] as String?,
      statename: json['statename'] as String?,
      districtname: json['districtname'] as String?,
      city: json['city'] as String?,
      address: json['address'] as String?,
      zipcode: json['zipcode'] as String?,
      branch: json['branch'] as String?,
      salemannumber: json['salemannumber'] as String?,
      branchlandline: json['branchlandline'] as String?,
      edpnumber: json['edpnumber'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'customer_id': customer_id,
      'customerName': customerName,
      'emailId': emailId,
      'phone': phone,
      'pan': pan,
      'registrationtype': registrationtype,
      'gst': gst,
      'terms': terms,
      'townName': townName,
      'statename': statename,
      'districtname': districtname,
      'city': city,
      'address': address,
      'zipcode': zipcode,
      'branch': branch,
      'salemannumber': salemannumber,
      'branchlandline': branchlandline,
      'edpnumber': edpnumber,
    };
  }
}
