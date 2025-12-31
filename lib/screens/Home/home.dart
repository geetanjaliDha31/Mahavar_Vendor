// ignore_for_file: prefer_const_constructors

import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mahavar_vendor/constants.dart';
import 'package:mahavar_vendor/screens/Notification/notification.dart';
import 'package:mahavar_vendor/screens/Refer%20Customer/refer_customer.dart';
import 'package:mahavar_vendor/screens/Service%20Request/submitted_request.dart';
import 'package:mahavar_vendor/screens/View%20Commision/view_commission.dart';
// import 'package:mahavar_vendor/widgets/drawer.dart';
import 'package:shared_preferences/shared_preferences.dart';

class HomePage extends StatefulWidget {
  final GlobalKey<ScaffoldState> scaffoldKey;

  const HomePage({
    super.key,
    required this.scaffoldKey,
  });

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _carouselIndex = 0;
  String imageUrl = '';

  List<String> imageList = [
    'assets/home_carousel.jpg',
    'assets/home_carousel.jpg',
    'assets/home_carousel.jpg',
    'assets/home_carousel.jpg',
    'assets/home_carousel.jpg',
  ];

  @override
  void initState() {
    super.initState();
    _getData();
  }

  _getData() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      imageUrl = prefs.getString("profile_image") ?? '';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      // extendBodyBehindAppBar: true,
      // drawer: const DrawerWidget(),
      appBar: PreferredSize(
        preferredSize: const Size(double.infinity, 60),
        child: Container(
          height: 60,
          alignment: Alignment.bottomCenter,
          padding: const EdgeInsets.only(bottom: 10, right: 15, left: 10),
          decoration: BoxDecoration(
            color: color1,
            borderRadius: const BorderRadius.only(
              bottomLeft: Radius.circular(10),
              bottomRight: Radius.circular(10),
            ),
          ),
          child: Row(
            children: [
              // IconButton(
              //   onPressed: () {
              //     print('tapped');
              //     widget.scaffoldKey.currentState?.openDrawer();
              //   },
              //   padding: const EdgeInsets.all(0),
              //   icon: SvgPicture.asset(
              //     "assets/menu_vector.svg",
              //     colorFilter:
              //         const ColorFilter.mode(Colors.white, BlendMode.srcIn),
              //     width: 16,
              //     height: 16,
              //   ),
              // ),
              const SizedBox(
                width: 20,
              ),
              Text(
                "Home",
                style: GoogleFonts.montserrat(
                    fontSize: 18, fontWeight: FontWeight.w600, color: color4),
              ),
              const Spacer(),
              const SizedBox(
                width: 25,
              ),
              IconButton(
                icon: Icon(
                  Icons.notifications_none_rounded,
                  size: 22,
                ),
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) => NotificationPage(),
                    ),
                  );
                },
                color: Colors.white,
              ),
              const SizedBox(
                width: 14,
              ),
              CircleAvatar(
                backgroundImage: NetworkImage(imageUrl),
                radius: 18,
              ),
            ],
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              height: 200,
              color: Colors.white,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const SizedBox(
                    height: 8,
                  ),
                  SizedBox(
                    height: 160,
                    child: CarouselSlider(
                      items: imageList.map((imagePath) {
                        return Container(
                          height: 130,
                          width: 320,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            image: DecorationImage(
                              image: AssetImage(imagePath),
                              fit: BoxFit.fitWidth,
                            ),
                          ),
                        );
                      }).toList(),
                      options: CarouselOptions(
                        height: 140,
                        // aspectRatio: 16/9,
                        viewportFraction: 1,
                        initialPage: 0,
                        enableInfiniteScroll: true,
                        autoPlay: true,
                        autoPlayInterval: const Duration(seconds: 15),
                        autoPlayAnimationDuration:
                            const Duration(milliseconds: 900),
                        autoPlayCurve: Curves.fastOutSlowIn,
                        onPageChanged: (index, reason) {
                          setState(() {
                            _carouselIndex = index;
                          });
                        },
                        scrollDirection: Axis.horizontal,
                      ),
                    ),
                  ),
                  const SizedBox(height: 5),
                  SizedBox(
                    height: 10,
                    width: 100,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: imageList.length,
                      itemBuilder: (BuildContext context, int index) {
                        return Container(
                          width: 9.0,
                          height: 9.0,
                          margin: const EdgeInsets.symmetric(horizontal: 4.0),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color:
                                _carouselIndex == index ? color1 : Colors.white,
                            border: _carouselIndex == index
                                ? Border.all(color: color1)
                                : Border.all(color: color3, width: 1),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
            Container(
              height: 70,
              color: color4,
              alignment: Alignment.center,
              padding: const EdgeInsets.fromLTRB(20, 10, 20, 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  ElevatedButton(
                    onPressed: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (context) => ViewCommission(
                            scaffoldKey: widget.scaffoldKey,
                            comingfromHome: true,
                          ),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: color4,
                      padding: const EdgeInsets.all(0),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                        side: BorderSide(
                          color: color1,
                        ),
                      ),
                      minimumSize: const Size(155, 45),
                      maximumSize: const Size(155, 45),
                    ),
                    child: Text(
                      "View Commissions",
                      style: TextStyle(
                        color: color1,
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (context) => const SubmittedRequestPage(),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: color1,
                      padding: const EdgeInsets.all(0),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                        side: BorderSide(
                          color: color1,
                        ),
                      ),
                      minimumSize: const Size(155, 45),
                      maximumSize: const Size(155, 45),
                    ),
                    child: const Text(
                      "Submitted Requests",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  )
                  // ElevatedButton(
                  //   onPressed: () {
                  //     Navigator.of(context).push(
                  //       MaterialPageRoute(
                  //         builder: (context) => const ReferCustomer(),
                  //       ),
                  //     );
                  //   },
                  //   style: ElevatedButton.styleFrom(
                  //     backgroundColor: color1,
                  //     padding: const EdgeInsets.all(0),
                  //     shape: RoundedRectangleBorder(
                  //       borderRadius: BorderRadius.circular(8),
                  //       side: BorderSide(
                  //         color: color1,
                  //       ),
                  //     ),
                  //     minimumSize: const Size(155, 45),
                  //     maximumSize: const Size(155, 45),
                  //   ),
                  //   child: const Text(
                  //     "Refer Customer",
                  //     style: TextStyle(
                  //       color: Colors.white,
                  //       fontSize: 13,
                  //       fontWeight: FontWeight.w500,
                  //     ),
                  //   ),
                  // )
                ],
              ),
            ),
            Container(
              // height: 375,
              padding: const EdgeInsets.all(20),
              color: Colors.white,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    "Earn commissions by referring customers!",
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: color1,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  Text(
                    "Share the love, share the rewards. Start referring today!",
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: color3,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  // const SizedBox(
                  //   height: 20,
                  // ),
                  Container(
                    height: 180,
                    width: 180,
                    decoration: const BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage(
                          "assets/refer_customer.png",
                        ),
                        fit: BoxFit.fill,
                      ),
                    ),
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  ElevatedButton(
                    onPressed: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (context) => const ReferCustomer(),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      padding: const EdgeInsets.all(0),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                        side: BorderSide(
                          color: color1,
                        ),
                      ),
                      minimumSize: const Size(155, 45),
                      maximumSize: const Size(155, 45),
                    ),
                    child: Text(
                      "Start Referring",
                      style: TextStyle(
                        color: color1,
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  )
                ],
              ),
            ),
            Container(
              height: 15,
              color: color4,
            ),
          ],
        ),
      ),
    );
  }
}
