import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mahavar_vendor/constants.dart';
import 'package:mahavar_vendor/provider/login_sliding_up.dart';
import 'package:mahavar_vendor/provider/mobileno_provider.dart';
import 'package:mahavar_vendor/screens/Bottom%20nav%20bar/bottom_nav_bar.dart';
import 'package:mahavar_vendor/screens/Getting%20started/getting_started.dart';
import 'package:mahavar_vendor/screens/Login/login.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'provider/panel_provider.dart';
// import 'package:flutter_windowmanager/flutter_windowmanager.dart';
import 'dart:io';
import 'package:onesignal_flutter/onesignal_flutter.dart';
import 'package:screen_protector/screen_protector.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
   if (Platform.isAndroid) {
    await ScreenProtector.preventScreenshotOn();
  }
  // WidgetsBinding.instance.addPostFrameCallback((timeStamp) async {
  //   if (Platform.isAndroid) {
  //     await FlutterWindowManager.addFlags(FlutterWindowManager.FLAG_SECURE);
  //   }
  // });
  OneSignal.Debug.setLogLevel(OSLogLevel.verbose);

  OneSignal.initialize("f6f6b5b3-9874-4e9b-97ca-4f8c3b79d529");

// The promptForPushNotificationsWithUserResponse function will show the iOS or Android push notification prompt. We recommend removing the following code and instead using an In-App Message to prompt for notification permission
  OneSignal.Notifications.requestPermission(true);

  playerId = OneSignal.User.pushSubscription.id;
  print("Player id : $playerId");

  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  void initState() {
    // TODO: implement initState
    getPref();
    super.initState();
  }

  bool? getStartedSeen;
  bool? login;

  void getPref() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    getStartedSeen = prefs.getBool("getStartedSeen");
    login = prefs.getBool("loginInned");
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => SlidingUpPanelProvider()),
        ChangeNotifierProvider(create: (context) => PanelProvider()),
        ChangeNotifierProvider(create: (_) => MobileNo()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Mahavar Vendor',
        theme: ThemeData(
          textTheme:
              GoogleFonts.montserratTextTheme(Theme.of(context).textTheme),
          colorScheme: ColorScheme.fromSeed(seedColor: color2),
          useMaterial3: true,
        ),
        home: getStartedSeen != null
            ? login != null
                ? const BottomNavBar()
                : const LoginPage()
            : const GettingStarted(),
      ),
    );
  }
}
