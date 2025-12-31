import 'package:flutter/material.dart';
// import 'package:flutter_keyboard_visibility/flutter_keyboard_visibility.dart';
import 'package:mahavar_vendor/constants.dart';
import 'package:mahavar_vendor/provider/panel_provider.dart';
import 'package:mahavar_vendor/screens/Bottom%20nav%20bar/bottom_nav_time.dart';
import 'package:mahavar_vendor/screens/Home/home.dart';
import 'package:mahavar_vendor/screens/Profile/profile.dart';
import 'package:mahavar_vendor/screens/View%20Commision/view_commission.dart';
// import 'package:mahavar_vendor/widgets/drawer.dart';
import 'package:provider/provider.dart';
import 'package:sliding_up_panel/sliding_up_panel.dart';
import 'package:toastification/toastification.dart';

class BottomNavBar extends StatefulWidget {
  const BottomNavBar({super.key});

  @override
  State<BottomNavBar> createState() => _BottomNavBarState();
}

class _BottomNavBarState extends State<BottomNavBar> {
  // bool keyboard = false;
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  final PageController _pageController = PageController();
  final PanelController _controller = PanelController();
  bool isPanelOpen = false;
  int _pageIndex = 0;


  void _setPage(int pageIndex) {
    setState(() {
      _pageController.jumpToPage(pageIndex);
      _pageIndex = pageIndex;
    });
  }

  DateTime? currentBackPressTime;
  Future<bool> onWillPop() {
    DateTime now = DateTime.now();
    if (!isPanelOpen) {
      if (currentBackPressTime == null ||
          now.difference(currentBackPressTime!) > const Duration(seconds: 2)) {
        if (_pageController.page == 0) {
          currentBackPressTime = now;
          toastification.show(
            context: context,
            title: const Text('Tap on back again to close'),
            alignment: const Alignment(0.5, 0.9),
            showProgressBar: false,
            autoCloseDuration: const Duration(seconds: 2),
          );
        } else {
          _setPage(0);
        }

        return Future.value(false);
      }
    } else {
      _controller.close();
      return Future.value(false);
    }
    return Future.value(true);
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: onWillPop,
      child: SafeArea(
        child: Stack(
          children: [
            Scaffold(
              key: _scaffoldKey,
              // drawer: const DrawerWidget(),
              backgroundColor: Colors.white,
              bottomNavigationBar: BottomAppBar(
                height: 60,
                elevation: 10,
                color: Colors.white,
                padding: EdgeInsets.zero,
                shadowColor: color3,
                clipBehavior: Clip.antiAlias,
                shape: const CircularNotchedRectangle(),
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                    // boxShadow: [
                    //   BoxShadow(
                    //     color: grey1,
                    //     spreadRadius: 10,
                    //     blurRadius: 12,
                    //     // offset: const Offset(0, 1),
                    //   ),
                    // ],
                  ),
                  child: Row(
                    children: [
                      BottomNavItem(
                          name: "Home",
                          iconData: Icons.home_outlined,
                          isSelected: _pageIndex == 0,
                          onTap: () => _setPage(0)),
                      BottomNavItem(
                          name: "View Commissions",
                          iconData: Icons.home_repair_service_outlined,
                          isSelected: _pageIndex == 1,
                          onTap: () => _setPage(1)),
                      BottomNavItem(
                          name: "Profile",
                          iconData: Icons.person_outline_rounded,
                          isSelected: _pageIndex == 2,
                          onTap: () => _setPage(2)),
                    ],
                  ),
                ),
              ),
              body: PageView(
                physics: const NeverScrollableScrollPhysics(),
                controller: _pageController,
                children: [
                  HomePage(
                    scaffoldKey: _scaffoldKey,
                  ),
                  ViewCommission(
                    scaffoldKey: _scaffoldKey,
                  ),
                  ProfilePage(
                    controller: _controller,
                  ),
                ],
              ),
            ),
            SlidingUpPanel(
              controller: _controller,
              minHeight: 0.0,
              maxHeight: context.watch<PanelProvider>().height,
              panelBuilder: (sc) {
                return context.watch<PanelProvider>().widget;
              },
              borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(30), topRight: Radius.circular(30)),
              backdropTapClosesPanel: true,
              // isDraggable: false,
              backdropEnabled: true,
              backdropColor: Colors.black,
              backdropOpacity: 0.4,
              onPanelOpened: () {
                isPanelOpen = true;
              },
              onPanelClosed: () {
                context
                    .read<PanelProvider>()
                    .openPanel(const SizedBox.shrink(), 0);
                isPanelOpen = false;
              },
            )
          ],
        ),
      ),
    );
  }
}
