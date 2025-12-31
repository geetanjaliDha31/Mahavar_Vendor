import 'dart:convert';

GetCustomerDetails GetCustomerDetailsFromJson(String str) => GetCustomerDetails.fromJson(json.decode(str));
String GetCustomerDetailsToJson(GetCustomerDetails data) => json.encode(data.toJson());

class GetCustomerDetails {
    String? response;
    bool? error;
    List<ResultArray>? resultArray;
    String? message;

    GetCustomerDetails({this.response, this.error, this.resultArray, this.message});

    GetCustomerDetails.fromJson(Map<String, dynamic> json) {
        response = json["response"];
        error = json["error"];
        resultArray = json["result_array"] == null ? null : (json["result_array"] as List).map((e) => ResultArray.fromJson(e)).toList();
        message = json["message"];
    }

    Map<String, dynamic> toJson() {
        final Map<String, dynamic> data = <String, dynamic>{};
        data["response"] = response;
        data["error"] = error;
        if(resultArray != null) {
            data["result_array"] = resultArray?.map((e) => e.toJson()).toList();
        }
        data["message"] = message;
        return data;
    }
}

class ResultArray {
    String? customerName;
    String? customerMobileNo;
    String? serviceDate;
    int? issueId;
    String? customerEmailAddress;
    int? pincode;
    String? city;
    String? buildingNumber;
    String? streetName;

    ResultArray({this.customerName, this.customerMobileNo, this.serviceDate, this.issueId, this.customerEmailAddress, this.pincode, this.city, this.buildingNumber, this.streetName});

    ResultArray.fromJson(Map<String, dynamic> json) {
        customerName = json["customer_name"];
        customerMobileNo = json["customer_mobile_no"];
        serviceDate = json["service_date"];
        issueId = json["issue_id"];
        customerEmailAddress = json["customer_email_address"];
        pincode = json["pincode"];
        city = json["city"];
        buildingNumber = json["building_number"];
        streetName = json["street_name"];
    }

    Map<String, dynamic> toJson() {
        final Map<String, dynamic> data = <String, dynamic>{};
        data["customer_name"] = customerName;
        data["customer_mobile_no"] = customerMobileNo;
        data["service_date"] = serviceDate;
        data["issue_id"] = issueId;
        data["customer_email_address"] = customerEmailAddress;
        data["pincode"] = pincode;
        data["city"] = city;
        data["building_number"] = buildingNumber;
        data["street_name"] = streetName;
        return data;
    }
}