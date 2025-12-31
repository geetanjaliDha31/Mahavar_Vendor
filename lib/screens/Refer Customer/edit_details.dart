import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mahavar_vendor/constants.dart';
import 'package:mahavar_vendor/http/http.dart';
import 'package:mahavar_vendor/models/get_service_detail.dart';
import 'package:mahavar_vendor/screens/Service%20Request/submitted_request.dart';
import 'package:mahavar_vendor/widgets/textfield.dart';
import 'package:mahavar_vendor/widgets/toast.dart';

class EditDetails extends StatefulWidget {
  final Map<String, dynamic> data;

  const EditDetails({
    super.key,
    required this.data,
  });

  @override
  State<EditDetails> createState() => _EditDetailsState();
}

class _EditDetailsState extends State<EditDetails> {
  TextEditingController fullName = TextEditingController();
  TextEditingController mobileno = TextEditingController();
  TextEditingController emailAddress = TextEditingController();
  TextEditingController requestIssue = TextEditingController();
  TextEditingController date = TextEditingController();
  TextEditingController pincode = TextEditingController();
  TextEditingController city = TextEditingController();
  TextEditingController address = TextEditingController();
  TextEditingController street = TextEditingController();
  TextEditingController addressType = TextEditingController();
  bool isDataLoaded = false;
  List<dynamic> issueList = [];
  String selectedIssueID = "";
  int selectedAddressType = 0;
  GetCustomerDetails? customerDetails;
  @override
  void initState() {
    super.initState();
    getData();
  }

  List<String> addressTypeList = [
    "Home",
    "Office",
    "Other",
  ];
  Future<void> getData() async {
    final response = await HttpApiCall().getDropdownData();

    if (response.isNotEmpty && response["result_array"].isNotEmpty) {
      print(response['result_array'][0]["issue_array"]);
      issueList = response['result_array'][0]["issue_array"];
      loadData().whenComplete(() => getPrefilledData());
      setState(() {
        isDataLoaded = true;
      });
    }
  }

  void setDropDown(String issueId) {
    for (int i = 0; i < issueList.length; i++) {
      if (issueList[i]['issue_id'] == issueId) {
        setState(() {
          requestIssue.text = issueList[i]['issue_name'];
          selectedIssueID = issueId;
        });
      }
    }
  }

  Future loadData() async {
    customerDetails = await HttpApiCall().getCustomerDetails({
      'calls_id': widget.data['calls_id'],
    });
  }

  Future<void> getPrefilledData() async {
    setState(() {
      fullName.text = customerDetails!.resultArray![0].customerName ?? '';
      mobileno.text = customerDetails!.resultArray![0].customerMobileNo ?? '';
      emailAddress.text =
          customerDetails!.resultArray![0].customerEmailAddress ?? '';
      setDropDown(customerDetails!.resultArray![0].issueId.toString());
      date.text = customerDetails!.resultArray![0].serviceDate ?? '';
      pincode.text = customerDetails!.resultArray![0].pincode.toString();
      city.text = customerDetails!.resultArray![0].city ?? '';
      address.text = customerDetails!.resultArray![0].buildingNumber ?? '';
      street.text = customerDetails!.resultArray![0].streetName ?? '';
    });
  }

  bool validateAndSubmitDetails() {
    List<String> missingFields = [];
    String errorMessage = "";

    if (fullName.text.isEmpty) {
      missingFields.add("Full Name");
    }

    if (mobileno.text.isEmpty) {
      missingFields.add("Mobile Number");
    }

    if (date.text.isEmpty) {
      missingFields.add("Schedule Service Date");
    }

    if (requestIssue.text.isEmpty) {
      missingFields.add("Select Issue");
    }

    if (emailAddress.text.isEmpty) {
      missingFields.add("Email Address");
    }
    if (address.text.isEmpty) {
      missingFields.add("Address");
    }
    if (pincode.text.isEmpty) {
      missingFields.add("Pincode");
    }
    if (city.text.isEmpty) {
      missingFields.add("City");
    }
    if (street.text.isEmpty) {
      missingFields.add("Street");
    }
    if (addressType.text.isEmpty) {
      missingFields.add("Address Type");
    }

    if (missingFields.isNotEmpty) {
      showToast(context, errorMessage, 5);
      return false;
    } else {
      return true;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        centerTitle: true,
        leading: Padding(
          padding: const EdgeInsets.fromLTRB(15, 8, 0, 8),
          child: ElevatedButton(
            onPressed: () {
              Navigator.of(context).pushAndRemoveUntil(
                MaterialPageRoute(
                  builder: (context) => const SubmittedRequestPage(),
                ),
                (route) => false,
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: color1,
              padding: const EdgeInsets.all(0),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              minimumSize: const Size(40, 40),
              maximumSize: const Size(40, 40),
            ),
            child: const Icon(
              Icons.arrow_back_rounded,
              color: Colors.white,
              size: 28,
            ),
          ),
        ),
        title: Text(
          "Refer Customer",
          style: GoogleFonts.montserrat(
              fontSize: 15, fontWeight: FontWeight.w500, color: color1),
        ),
        // backgroundColor: Colors.white,
        shadowColor: color3,
        elevation: 1.5,
      ),
      body: !isDataLoaded
          ? const Center(
              child: CircularProgressIndicator(),
            )
          : FutureBuilder(
              future: HttpApiCall().getCustomerDetails(
                {
                  'calls_id': widget.data['calls_id'],
                },
              ),
              builder: (context, snapshot) {
                if (snapshot.hasData) {
                  return SingleChildScrollView(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(20, 15, 20, 15),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Center(
                            child: Text(
                              "Edit Customer Service Request Details",
                              style: TextStyle(
                                color: color1,
                                fontWeight: FontWeight.w600,
                                fontSize: 13,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ),
                          const SizedBox(
                            height: 20,
                          ),
                          TextBox(
                            controller: fullName,
                            hinttext: "Full Name",
                            label: "Full Name",
                            icon: Icons.person,
                            isNumber: false,
                            obscureText: false,
                          ),
                          const SizedBox(
                            height: 10,
                          ),
                          TextBox(
                            controller: mobileno,
                            hinttext: "Mobile Number",
                            label: "Mobile Number",
                            icon: Icons.phone,
                            isNumber: true,
                            obscureText: false,
                          ),
                          const SizedBox(
                            height: 10,
                          ),
                          TextBox(
                            controller: emailAddress,
                            hinttext: "Email Address",
                            label: "Email Address",
                            icon: Icons.mail_outline_outlined,
                            obscureText: false,
                          ),
                          const SizedBox(
                            height: 10,
                          ),
                          DropdownMenu<dynamic>(
                            width: MediaQuery.of(context).size.width * 0.89,
                            textStyle: const TextStyle(fontSize: 13),
                            label: Text(
                              "Service Request Issue",
                              style: TextStyle(color: color3, fontSize: 13),
                            ),
                            trailingIcon: Icon(
                              CupertinoIcons.chevron_down,
                              color: color3,
                            ),
                            selectedTrailingIcon: Icon(
                              CupertinoIcons.chevron_up,
                              color: color3,
                            ),
                            menuStyle: const MenuStyle(
                                backgroundColor:
                                    MaterialStatePropertyAll(Colors.white)),
                            inputDecorationTheme: InputDecorationTheme(
                              constraints: const BoxConstraints(maxHeight: 50),
                              border: OutlineInputBorder(
                                borderSide: BorderSide(color: color3),
                                borderRadius: BorderRadius.circular(
                                  10,
                                ),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderSide: BorderSide(color: color3),
                                borderRadius: BorderRadius.circular(
                                  10,
                                ),
                              ),
                            ),
                            onSelected: (dynamic value) {
                              setState(() {
                                requestIssue.text = value!['issue_name'];
                                selectedIssueID = value!['issue_id'].toString();
                              });
                            },
                            controller: requestIssue,
                            // underline: SizedBox.shrink(),
                            dropdownMenuEntries: issueList
                                .map<DropdownMenuEntry<dynamic>>(
                                    (dynamic value) {
                              return DropdownMenuEntry<dynamic>(
                                value: value,
                                label: value['issue_name'],
                              );
                            }).toList(),
                          ),
                          const SizedBox(
                            height: 15,
                          ),
                          TextBox(
                            controller: date,
                            hinttext: "Service Date",
                            label: "Service Date",
                            icon: Icons.calendar_month_outlined,
                            obscureText: false,
                            onTap: () {
                              showDatePicker(
                                context: context,
                                initialDate: DateTime.now(),
                                firstDate: DateTime(1999),
                                lastDate: DateTime(DateTime.now().year + 10),
                                selectableDayPredicate: (DateTime date) {
                                  // Disable previous dates (highlighting)
                                  return date.isAfter(DateTime.now()
                                      .subtract(const Duration(days: 1)));
                                },
                              ).then((value) {
                                setState(() {
                                  date.text =
                                      value!.toLocal().toString().split(' ')[0];
                                });
                              });
                            },
                          ),
                          const SizedBox(
                            height: 10,
                          ),
                          const Text(
                            "Service Address",
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(
                            height: 15,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              TextBox(
                                controller: pincode,
                                hinttext: "Pincode",
                                label: "",
                                obscureText: false,
                                isNumber: true,
                                width: 155,
                              ),
                              TextBox(
                                controller: city,
                                hinttext: "City",
                                label: "",
                                width: 155,
                                obscureText: false,
                              ),
                            ],
                          ),
                          const SizedBox(
                            height: 10,
                          ),
                          TextBox(
                            controller: address,
                            hinttext:
                                "House No. / Apartment Name / Area / Locality",
                            label: "",
                            obscureText: false,
                            height: 120,
                            maxLines: 3,
                          ),
                          const SizedBox(
                            height: 10,
                          ),
                          TextBox(
                            controller: street,
                            hinttext: "Street Name / Landmark",
                            label: "",
                            obscureText: false,
                          ),
                          const SizedBox(
                            height: 15,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              const Text(
                                "Set address as:    ",
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              for (int i = 0; i < addressTypeList.length; i++)
                                InkWell(
                                  onTap: () {
                                    setState(() {
                                      selectedAddressType = i;
                                      addressType.text = addressTypeList[i];
                                    });
                                  },
                                  splashColor: Colors.white,
                                  child: Container(
                                    height: 30,
                                    width: 60,
                                    margin: const EdgeInsets.only(right: 10),
                                    alignment: Alignment.center,
                                    decoration: BoxDecoration(
                                      color: selectedAddressType == i
                                          ? color2
                                          : Colors.white,
                                      border: Border.all(
                                        color: color2,
                                      ),
                                      borderRadius: BorderRadius.circular(3),
                                    ),
                                    child: Text(
                                      addressTypeList[i],
                                      style: TextStyle(
                                        color: selectedAddressType == i
                                            ? Colors.white
                                            : color2,
                                        fontSize: 12,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                )
                            ],
                          ),
                          const SizedBox(
                            height: 40,
                          ),
                          Center(
                            child: ElevatedButton(
                              onPressed: () {
                                HttpApiCall().editServiceRequest(context, {
                                  'calls_id': widget.data['calls_id'],
                                  'full_name': fullName.text,
                                  'mobile_no': mobileno.text,
                                  'email_address': emailAddress.text,
                                  'issue_id': selectedIssueID,
                                  'service_date': date.text,
                                  'pincode': pincode.text,
                                  'city': city.text,
                                  'house_no': address.text,
                                  'street_name': street.text,
                                });
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: color2,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(5),
                                ),
                                padding: const EdgeInsets.all(0),
                                minimumSize: const Size(170, 45),
                                maximumSize: const Size(170, 45),
                              ),
                              child: const Text(
                                "Submit Details",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(
                            height: 20,
                          )
                        ],
                      ),
                    ),
                  );
                } else if (snapshot.hasError) {
                  return const Center(
                    child: Text('No Internet Connection'),
                  );
                } else {
                  return const Center(
                    child: CircularProgressIndicator(),
                  );
                }
              },
            ),
    );
  }
}
