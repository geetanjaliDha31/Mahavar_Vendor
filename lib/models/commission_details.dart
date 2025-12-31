import 'dart:convert';

CommissionDetails CommissionDetailsFromJson(String str) =>
    CommissionDetails.fromJson(json.decode(str));
String CommissionDetailsToJson(CommissionDetails data) =>
    json.encode(data.toJson());

class CommissionDetails {
  String? response;
  bool? error;
  List<ResultArray>? resultArray;
  String? message;

  CommissionDetails(
      {this.response, this.error, this.resultArray, this.message});

  CommissionDetails.fromJson(Map<String, dynamic> json) {
    response = json["response"];
    error = json["error"];
    resultArray = json["result_array"] == null
        ? null
        : (json["result_array"] as List)
            .map((e) => ResultArray.fromJson(e))
            .toList();
    message = json["message"];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data["response"] = response;
    data["error"] = error;
    if (resultArray != null) {
      data["result_array"] = resultArray?.map((e) => e.toJson()).toList();
    }
    data["message"] = message;
    return data;
  }
}

class ResultArray {
  String? customerName;
  int? vendorCommission;
  String? commission_date;
  int? callsId;

  ResultArray(
      {this.customerName, this.vendorCommission, this.commission_date, this.callsId});

  ResultArray.fromJson(Map<String, dynamic> json) {
    customerName = json["customer_name"];
    commission_date = json['commission_date'];
    vendorCommission = json["vendor_commission"];
    callsId = json["calls_id"];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data["customer_name"] = customerName;
    data['commission_date'] = commission_date;
    data["vendor_commission"] = vendorCommission;
    data["calls_id"] = callsId;
    return data;
  }
}
