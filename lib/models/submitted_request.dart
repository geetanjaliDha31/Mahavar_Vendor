import 'dart:convert';

SubmittedRequests SubmittedRequestsFromJson(String str) => SubmittedRequests.fromJson(json.decode(str));
String SubmittedRequestsToJson(SubmittedRequests data) => json.encode(data.toJson());


class SubmittedRequests{
    String? response;
    bool? error;
    List<ResultArray>? resultArray;
    String? message;

    SubmittedRequests({this.response, this.error, this.resultArray, this.message});

    SubmittedRequests.fromJson(Map<String, dynamic> json) {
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
    int? callsId;
    String? customerName;
    String? customerMobileNo;
    String? serviceDate;

    ResultArray({this.callsId, this.customerName, this.customerMobileNo, this.serviceDate});

    ResultArray.fromJson(Map<String, dynamic> json) {
        callsId = json["calls_id"];
        customerName = json["customer_name"];
        customerMobileNo = json["customer_mobile_no"];
        serviceDate = json["service_date"];
    }

    Map<String, dynamic> toJson() {
        final Map<String, dynamic> data = <String, dynamic>{};
        data["calls_id"] = callsId;
        data["customer_name"] = customerName;
        data["customer_mobile_no"] = customerMobileNo;
        data["service_date"] = serviceDate;
        return data;
    }
}