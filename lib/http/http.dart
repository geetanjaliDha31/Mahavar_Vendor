// ignore_for_file: use_build_context_synchronously, avoid_print, prefer_const_constructors, unused_element

import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:mahavar_vendor/models/commission_details.dart';
import 'package:mahavar_vendor/models/get_notification.dart';
import 'package:mahavar_vendor/models/get_service_detail.dart';
import 'package:mahavar_vendor/models/submitted_request.dart';
import 'package:mahavar_vendor/screens/Bottom%20nav%20bar/bottom_nav_bar.dart';
import 'package:mahavar_vendor/screens/Login/pin_page.dart';
import 'package:mahavar_vendor/screens/Service%20Request/submitted_request.dart';
import 'package:mahavar_vendor/screens/Signup/signup.dart';
import 'package:mahavar_vendor/widgets/toast.dart';
import 'package:mahavar_vendor/constants.dart';
import 'package:shared_preferences/shared_preferences.dart';

class HttpApiCall {
  Future<String> retrieveUserId() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    print("vendor id $vendorId");
    return vendorId = prefs.getString('vendor_id') ?? '';
  }

  Future<void> referCustomer(
      BuildContext context, Map<String, dynamic> data) async {
    String vendorId = await retrieveUserId();
    var request = http.MultipartRequest(
        'POST', Uri.parse('$mainUrl/refer_customers.php'));
    request.fields.addAll({
      'API_KEY': apikey,
      'vendor_id': vendorId,
      'full_name': data['full_name'],
      'mobile_no': data['mobile_no'],
      'email_address': data['email_address'],
      'issue_id': data['issue_id'],
      'service_date': data['service_date'],
      'pincode': data['pincode'],
      'city': data['city'],
      'house_no': data['house_no'],
      'street_name': data['street_name'],
      'address_type': data['address_type'],
    });

    http.StreamedResponse response = await request.send();
    var responsedata = await http.Response.fromStream(response);

    if (response.statusCode == 200) {
      final d = json.decode(responsedata.body) as Map<String, dynamic>;

      showToast(context, d['message'], 3);
      print(d['message']);
      if (d['error'] == false) {
        Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(
              builder: (context) => const BottomNavBar(),
            ),
            (route) => false);
      }
    } else {
      print('inside else');
      print(response.reasonPhrase);
    }
  }

  Future<Map<String, dynamic>> getDropdownData() async {
    var request = http.MultipartRequest(
        'POST', Uri.parse('$mainUrl/get_all_parameters.php'));
    request.fields.addAll({
      'API_KEY': apikey,
    });

    http.StreamedResponse response = await request.send();
    var responsedata = await http.Response.fromStream(response);

    if (response.statusCode == 200) {
      return json.decode(responsedata.body) as Map<String, dynamic>;
    } else {
      print(response.reasonPhrase);
      return {};
    }
  }

  Future<CommissionDetails?> viewCommissionDetails() async {
    String vendorId = await retrieveUserId();

    var request = http.MultipartRequest(
        'POST', Uri.parse('$mainUrl/commission_credited.php'));
    request.fields.addAll({
      'API_KEY': apikey,
      "vendor_id": vendorId,
    });

    http.StreamedResponse response = await request.send();
    var responsedata = await http.Response.fromStream(response);

    if (response.statusCode == 200) {
      return CommissionDetailsFromJson(responsedata.body);
    } else {
      print("in else");
      print(response.reasonPhrase);
    }
    return null;
  }

  Future<SubmittedRequests?> getSubmittedRequests() async {
    String vendorId = await retrieveUserId();

    var request = http.MultipartRequest(
        'POST', Uri.parse('$mainUrl/submitted_service_request.php'));
    request.fields.addAll({
      'API_KEY': apikey,
      "vendor_id": vendorId,
    });

    http.StreamedResponse response = await request.send();
    var responsedata = await http.Response.fromStream(response);

    if (response.statusCode == 200) {
      return SubmittedRequestsFromJson(responsedata.body);
    } else {
      print("in else");
      print(response.reasonPhrase);
    }
    return null;
  }

  Future<void> cancelServiceRequest(
      BuildContext context, Map<String, dynamic> data) async {
    String vendorId = await retrieveUserId();

    var request =
        http.MultipartRequest('POST', Uri.parse('$mainUrl/cancel_request.php'));
    request.fields.addAll({
      'API_KEY': apikey,
      "calls_id": data['calls_id'],
      "vendor_id": vendorId,
    });

    http.StreamedResponse response = await request.send();
    var responsedata = await http.Response.fromStream(response);

    if (response.statusCode == 200) {
      final d = json.decode(responsedata.body) as Map<String, dynamic>;
      print('inside if');
      print(d);
      showToast(context, d['message'], 3);
      Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(
            builder: (context) => SubmittedRequestPage(),
          ),
          (route) => false);
      print(d['message']);
    } else {
      print('else');
      print(response.reasonPhrase);
    }
  }

  Future<void> editServiceRequest(
      BuildContext context, Map<String, dynamic> data) async {
    String vendorId = await retrieveUserId();

    var request = http.MultipartRequest(
        'POST', Uri.parse('$mainUrl/update_service_details.php'));
    request.fields.addAll({
      'API_KEY': apikey,
      "vendor_id": vendorId,
      'calls_id': data['calls_id'],
      'full_name': data['full_name'],
      'mobile_no': data['mobile_no'],
      'email_address': data['email_address'],
      'issue_id': data['issue_id'],
      'service_date': data['service_date'],
      'pincode': data['pincode'],
      'city': data['city'],
      'house_no': data['house_no'],
      'street_name': data['street_name'],
    });

    http.StreamedResponse response = await request.send();
    var responsedata = await http.Response.fromStream(response);

    if (response.statusCode == 200) {
      final d = json.decode(responsedata.body) as Map<String, dynamic>;

      showToast(context, d['message'], 3);
      print(d);
      print(d['message']);
      if (d['error'] == false) {
        Navigator.of(context).pushAndRemoveUntil(
            MaterialPageRoute(
                builder: (context) => const SubmittedRequestPage()),
            (route) => false);
      }
    } else {
      print(response.reasonPhrase);
    }
  }

  Future<GetCustomerDetails?> getCustomerDetails(
      Map<String, dynamic> data) async {
    String vendorId = await retrieveUserId();

    var request = http.MultipartRequest(
        'POST', Uri.parse('$mainUrl/get_single_service_request.php'));
    request.fields.addAll({
      'API_KEY': apikey,
      "vendor_id": vendorId,
      'calls_id': data['calls_id'],
    });

    http.StreamedResponse response = await request.send();
    var responsedata = await http.Response.fromStream(response);

    if (response.statusCode == 200) {
      return GetCustomerDetailsFromJson(responsedata.body);
    } else {
      print(response.reasonPhrase);
    }
    return null;
  }

  Future<void> registerUser(
      BuildContext context, Map<String, dynamic> data) async {
    var request = http.MultipartRequest(
        'POST', Uri.parse('$mainUrl/register_vendor.php'));
    request.fields.addAll({
      'API_KEY': apikey,
      'mobile_no': data['mobile_no'],
      "firstname": data['firstname'],
      "lastname": data['lastname'],
      'user_email': data['user_email'],
      'player_id': data['player_id'],
    });

    http.StreamedResponse response = await request.send();
    var responsedata = await http.Response.fromStream(response);

    if (response.statusCode == 200) {
      final d = json.decode(responsedata.body);

      showToast(context, d['message'], 3);
      print(d['message']);
      if (d['isRegistered'] == true) {
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (context) => const BottomNavBar(),
          ),
        );

        final SharedPreferences prefs = await SharedPreferences.getInstance();
        await prefs.setBool("loginInned", true);
        await prefs.setString("mobile_no", d['mobile_no']);
        await prefs.setString("first_name", d["first_name"]);
        await prefs.setString("last_name", d["last_name"]);
        await prefs.setString("email", d["email"]);
        await prefs.setString("profile_image", d["profile_image"]);
        await prefs.setString("vendor_id", d['vendor_id'].toString());
      }
    } else {
      print(response.reasonPhrase);
    }
  }

  Future<void> sendOTP(BuildContext context, Map<String, dynamic> data) async {
    var request =
        http.MultipartRequest('POST', Uri.parse('$mainUrl/sendOTP.php'));
    request.fields.addAll({
      'API_KEY': apikey,
      "mobile": data['mobile'],
    });

    http.StreamedResponse response = await request.send();
    var responsedata = await http.Response.fromStream(response);

    if (response.statusCode == 200) {
      final d = json.decode(responsedata.body) as Map<String, dynamic>;
      showToast(context, d['message'], 3);
      print(d['message']);
      if (d['error'] == false) {
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (context) => PinPage(
              data: data,
            ),
          ),
        );
      }
    } else {
      print(response.reasonPhrase);
    }
  }

  Future<void> verifyOTP(
      BuildContext context, Map<String, dynamic> data) async {
    var request =
        http.MultipartRequest('POST', Uri.parse('$mainUrl/verifyOTP.php'));
    request.fields.addAll({
      'API_KEY': apikey,
      "mobile": data['mobile'],
      'otp': data['otp'],
      'player_id': data['player_id'],
    });

    http.StreamedResponse response = await request.send();
    var responsedata = await http.Response.fromStream(response);

    if (response.statusCode == 200) {
      final d = json.decode(responsedata.body) as Map<String, dynamic>;

      print(d['message']);
      showToast(context, d['message'], 3);

      if (d['isRegistered'] == false) {
        print(responsedata.body);
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (context) => const SignUp(),
          ),
        );
      } else {
        final SharedPreferences prefs = await SharedPreferences.getInstance();
        await prefs.setBool("loginInned", true);
        await prefs.setString("mobile_no", d['mobile_no']);
        await prefs.setString("first_name", d["first_name"]);
        await prefs.setString("last_name", d["last_name"]);
        await prefs.setString("email", d["email"]);
        await prefs.setString("profile_image", d["profile_image"]);
        await prefs.setString("vendor_id", d['vendor_id'].toString());

        Navigator.of(context).pushAndRemoveUntil(
          MaterialPageRoute(
            builder: (context) => const BottomNavBar(),
          ),
          (route) => false,
        );
      }
    } else {
      print(response.reasonPhrase);
    }
  }

  Future<void> resendOTP(
      BuildContext context, Map<String, dynamic> data) async {
    var request =
        http.MultipartRequest('POST', Uri.parse('$mainUrl/resendOTP.php'));
    request.fields.addAll({
      'API_KEY': apikey,
      "mobile": data['mobile'],
    });

    http.StreamedResponse response = await request.send();
    var responsedata = await http.Response.fromStream(response);

    if (response.statusCode == 200) {
      final d = json.decode(responsedata.body) as Map<String, dynamic>;

      showToast(context, d['message'], 3);
      print(d['message']);
    } else {
      print(response.reasonPhrase);
    }
  }

  Future<void> updateProfileDetails(
      BuildContext context, Map<String, dynamic> data) async {
    String vendorId = await retrieveUserId();

    var request = http.MultipartRequest(
        'POST', Uri.parse('$mainUrl/update_vendor_details.php'));
    request.fields.addAll({
      'API_KEY': apikey,
      'vendor_id': vendorId,
      'first_name': data['first_name'],
      'last_name': data['last_name'],
      'email': data['email'],
    });

    http.StreamedResponse response = await request.send();
    var responsedata = await http.Response.fromStream(response);

    if (response.statusCode == 200) {
      final d = json.decode(responsedata.body) as Map<String, dynamic>;
      final SharedPreferences prefs = await SharedPreferences.getInstance();
      await prefs.setString("first_name", data['first_name']);
      await prefs.setString("last_name", data['last_name']);
      await prefs.setString("email", data['email']);
      showToast(context, d['message'], 3);
      print(d['message']);
      if (d['error'] == false) {
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(
            builder: (context) => const BottomNavBar(),
          ),
        );
      }
    } else {
      print("error");
      print(response.reasonPhrase);
    }
  }

  Future<GetNotification?> getNotification() async {
    String vendorId = await retrieveUserId();

    var request = http.MultipartRequest(
        'POST', Uri.parse('$mainUrl/get_vendor_notification.php'));
    request.fields.addAll({
      'API_KEY': apikey,
      "vendor_id": vendorId,
    });

    http.StreamedResponse response = await request.send();
    var responsedata = await http.Response.fromStream(response);

    if (response.statusCode == 200) {
      return GetNotificationFromJson(responsedata.body);
    } else {
      print(response.reasonPhrase);
    }
    return null;
  }

  Future<void> deleteNotification(
      BuildContext context, List<dynamic> notificationId) async {
    String vendorId = await retrieveUserId();

    var request = http.MultipartRequest(
        'POST', Uri.parse('$mainUrl/delete_vendor_notifications.php'));

    request.fields['API_KEY'] = apikey;
    request.fields['vendor_id'] = vendorId;

    for (int i = 0; i < notificationId.length; i++) {
      request.fields['notification_id_array[$i]'] =
          notificationId[i].toString();
    }

    print(notificationId);
    http.StreamedResponse response = await request.send();
    var responsedata = await http.Response.fromStream(response);

    if (response.statusCode == 200) {
      final d = json.decode(responsedata.body) as Map<String, dynamic>;
      print(d);
      showToast(context, d['message'], 3);
      if (d['error'] == false || d['error'] == true) {
        Navigator.pop(context);
      }
      print(d['message']);
    } else {
      print(response.reasonPhrase);
    }
  }

  Future<void> updateMobileNumber(
      BuildContext context, Map<String, dynamic> data) async {
    String vendorId = await retrieveUserId();

    var request = http.MultipartRequest(
        'POST', Uri.parse('$mainUrl/update_mobile_verify_otp.php'));
    request.fields.addAll({
      'API_KEY': apikey,
      'vendor_id': vendorId,
      "mobile": data['mobile'],
      'otp': data['otp'],
    });

    http.StreamedResponse response = await request.send();
    var responsedata = await http.Response.fromStream(response);

    if (response.statusCode == 200) {
      final d = json.decode(responsedata.body) as Map<String, dynamic>;

      showToast(context, d['message'], 3);
      print(d['message']);
      if (d["isRegistered"] == true) {
        final SharedPreferences prefs = await SharedPreferences.getInstance();
        await prefs.setString("mobile_no", d['mobile_no']);

        Navigator.of(context).pushAndRemoveUntil(
          MaterialPageRoute(
            builder: (context) => const BottomNavBar(),
          ),
          (route) => false,
        );
      } else {
        print('error');
      }
    } else {
      print(response.reasonPhrase);
    }
  }
}
