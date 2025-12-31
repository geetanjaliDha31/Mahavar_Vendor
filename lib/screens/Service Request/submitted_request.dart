import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mahavar_vendor/constants.dart';
import 'package:mahavar_vendor/http/http.dart';
import 'package:mahavar_vendor/models/submitted_request.dart';
import 'package:mahavar_vendor/screens/Bottom%20nav%20bar/bottom_nav_bar.dart';
import 'package:mahavar_vendor/screens/Service%20Request/no_service_page.dart';
import 'package:mahavar_vendor/screens/Service%20Request/service_card.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SubmittedRequestPage extends StatefulWidget {
  const SubmittedRequestPage({
    super.key,
  });

  @override
  State<SubmittedRequestPage> createState() => _SubmittedRequestPageState();
}

class _SubmittedRequestPageState extends State<SubmittedRequestPage> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getVendorId();
  }

  String? vendor_id;

  void getVendorId() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    vendor_id = prefs.getString("vendor_id") ?? '';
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
                  builder: (context) => const BottomNavBar(),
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
          "Submitted Service Requests",
          style: GoogleFonts.montserrat(
              fontSize: 15, fontWeight: FontWeight.w500, color: color1),
        ),
        // backgroundColor: Colors.white,
        shadowColor: color3,
        elevation: 1.5,
      ),
      body: SafeArea(
        child: FutureBuilder(
          future: HttpApiCall().getSubmittedRequests(),
          builder: (context, snapshot) {
            if (snapshot.hasData) {
              SubmittedRequests temp = snapshot.data!;
              final data = temp.resultArray!;

              List<Map<String, dynamic>> SubmittedRequestPageList = [];

              for (int i = 0; i < data.length; i++) {
                SubmittedRequestPageList.add({
                  'calls_id': data[i].callsId.toString(),
                  'customer_name': data[i].customerName,
                  'mobile_no': data[i].customerMobileNo,
                  "date": data[i].serviceDate,
                });
              }

              return SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SubmittedRequestPageList.isEmpty
                        ? const Column(
                            children: [
                              SizedBox(
                                height: 100,
                              ),
                              NoServicePage(),
                            ],
                          )
                        : ListView.builder(
                            physics: const NeverScrollableScrollPhysics(),
                            shrinkWrap: true,
                            itemCount: SubmittedRequestPageList.length,
                            itemBuilder: (context, index) {
                              return ServiceCard(
                                data: SubmittedRequestPageList[index],
                              );
                            },
                          ),
                  ],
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
      ),
    );
  }
}
