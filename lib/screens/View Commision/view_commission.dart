import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mahavar_vendor/constants.dart';
import 'package:mahavar_vendor/http/http.dart';
import 'package:mahavar_vendor/models/commission_details.dart';
import 'package:mahavar_vendor/screens/Bottom%20nav%20bar/bottom_nav_bar.dart';
import 'package:mahavar_vendor/screens/View%20Commision/no_commision_page.dart';
// import 'package:mahavar_vendor/widgets/drawer.dart';

class ViewCommission extends StatefulWidget {
  final GlobalKey<ScaffoldState> scaffoldKey;
  final bool comingfromHome;

  const ViewCommission(
      {super.key, required this.scaffoldKey, this.comingfromHome = false});

  @override
  State<ViewCommission> createState() => _ViewCommissionState();
}

class _ViewCommissionState extends State<ViewCommission> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      // drawer: const DrawerWidget(),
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
          "Commission Credited",
          style: GoogleFonts.montserrat(
              fontSize: 15, fontWeight: FontWeight.w500, color: color1),
        ),
        // backgroundColor: Colors.white,
        shadowColor: color3,
        elevation: 1.5,
      ),
      body: FutureBuilder(
        future: HttpApiCall().viewCommissionDetails(),
        builder: (context, snapshot) {
          if (snapshot.hasData) {
            CommissionDetails details = snapshot.data!;
            final list = details.resultArray!;

            final List<Map<String, dynamic>> data = [];
            for (int i = 0; i < list.length; i++) {
              data.add({
                'call_id': list[i].callsId.toString(),
                'customer_name': list[i].customerName,
                'date': "Received on ${list[i].commission_date}",
                'amount': "+ ₹${list[i].vendorCommission}",
              });
            }

            return SingleChildScrollView(
              child: Column(
                children: [
                  data.isEmpty
                      ? const Column(
                          children: [
                            SizedBox(
                              height: 100,
                            ),
                            NoCommissionPage(),
                          ],
                        )
                      : ListView.builder(
                          physics: const NeverScrollableScrollPhysics(),
                          shrinkWrap: true,
                          itemCount: data.length,
                          itemBuilder: (context, index) {
                            return Column(
                              children: [
                                Divider(
                                  color: color3.withOpacity(0.6),
                                  height: 1,
                                ),
                                Container(
                                  height: 70,
                                  padding:
                                      const EdgeInsets.fromLTRB(20, 10, 15, 10),
                                  child: Row(
                                    children: [
                                      Container(
                                        height: 40,
                                        width: 40,
                                        margin:
                                            const EdgeInsets.only(right: 15),
                                        decoration: const BoxDecoration(
                                          shape: BoxShape.circle,
                                          image: DecorationImage(
                                            image: AssetImage(
                                                'assets/doraemon.png'),
                                            fit: BoxFit.fill,
                                          ),
                                        ),
                                      ),
                                      Expanded(
                                        child: Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceAround,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              data[index]['customer_name'],
                                              style: const TextStyle(
                                                color: Colors.black,
                                                fontWeight: FontWeight.w600,
                                                fontSize: 13,
                                              ),
                                            ),
                                            Text(
                                              data[index]['date'],
                                              style: TextStyle(
                                                color: color5,
                                                fontWeight: FontWeight.w400,
                                                fontSize: 10,
                                              ),
                                            )
                                          ],
                                        ),
                                      ),
                                      const SizedBox(
                                        width: 10,
                                      ),
                                      Text(
                                        data[index]['amount'],
                                        style: TextStyle(
                                          color: green,
                                          fontWeight: FontWeight.w600,
                                          fontSize: 14,
                                        ),
                                      )
                                    ],
                                  ),
                                ),
                              ],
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
    );
  }
}
