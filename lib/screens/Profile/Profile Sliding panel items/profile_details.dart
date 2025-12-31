// ignore_for_file: unused_import

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mahavar_vendor/constants.dart';
import 'package:mahavar_vendor/http/http.dart';
import 'package:mahavar_vendor/provider/mobileno_provider.dart';
import 'package:mahavar_vendor/provider/panel_provider.dart';
import 'package:mahavar_vendor/widgets/textfield.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sliding_up_panel/sliding_up_panel.dart';

// ignore: must_be_immutable
class ProfiledetailsPage extends StatefulWidget {
  PanelController controller;
  ProfiledetailsPage({super.key, required this.controller});

  @override
  State<ProfiledetailsPage> createState() => _ProfiledetailsPageState();
}

class _ProfiledetailsPageState extends State<ProfiledetailsPage> {
  TextEditingController firstname = TextEditingController();
  TextEditingController lastname = TextEditingController();
  TextEditingController email = TextEditingController();
  TextEditingController mobileno = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  bool valueCheck = false;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _updateData();
  }

  @override
  void dispose() {
    // TODO: implement dispose
    firstname.dispose();
    // lastname.dispose();
    email.dispose();
    mobileno.dispose();
    super.dispose();
  }

  Future<void> _updateData() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      firstname.text = prefs.getString('first_name') ?? '';
      lastname.text = prefs.getString('last_name') ?? '';
      email.text = prefs.getString('email') ?? '';
      mobileno.text = prefs.getString("mobile_no") ?? '';
    });
  }

  Future<void> _saveData() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.setString('first_name', firstname.text);
    prefs.setString('last_name', lastname.text);
    prefs.setString('email', email.text);
  }

  @override
  Widget build(BuildContext context) {
    // String mobileNumber = Provider.of<MobileNo>(context).mobileNumber;
    return Material(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(28, 10, 28, 0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Profile Details",
                    style: GoogleFonts.montserrat(
                        fontSize: 18,
                        color: color2,
                        fontWeight: FontWeight.w600),
                  ),
                  IconButton(
                      onPressed: () {
                        widget.controller.close();

                        // dispose();
                      },
                      icon: Icon(
                        Icons.close_rounded,
                        size: 28,
                        color: color2,
                      ))
                ],
              ),
              const SizedBox(
                height: 8,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextBox(
                    controller: firstname,
                    label: "First Name",
                    obscureText: false,
                    hinttext: "First Name",
                    width: 150,
                    height: 55,
                  ),
                  TextBox(
                    controller: lastname,
                    label: "Last Name",
                    hinttext: "Last Name",
                    obscureText: false,
                    width: 150,
                    height: 55,
                  ),
                ],
              ),
              //   TextBox(
              //   controller: firstname,
              //   label: "Full Name",
              //   obscureText: false,
              //   hinttext: "Full Name",
              //   height: 55,
              //   icon: Icons.person,
              // ),
              const SizedBox(
                height: 8,
              ),
              TextBox(
                controller: mobileno,
                label: "Mobile number",
                hinttext: "$mobileno",
                readOnly: true,
                style: GoogleFonts.montserrat(color: color3, fontSize: 13),
                obscureText: false,
                height: 55,
                isNumber: true,
                icon: Icons.phone_android_rounded,
              ),
              const SizedBox(
                height: 8,
              ),
              TextBox(
                controller: email,
                label: "Email Address",
                hinttext: "Email Address",
                obscureText: false,
                height: 55,
                validator: (value) {
                  if (!RegExp(r'^[\w-]+(\.[\w-]+)*@[\w-]+(\.[\w-]+)+$')
                      .hasMatch(value!)) {
                    return 'Please enter a valid email address';
                  }
                  return null;
                },
                icon: Icons.mail_rounded,
              ),
              const SizedBox(
                height: 20,
              ),
              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    HttpApiCall().updateProfileDetails(context, {
                      'first_name': firstname.text,
                      'last_name': lastname.text,
                      'email': email.text,
                    }).then((_) {
                      _saveData();
                    });
                  } else {
                    print('Error in updating profile');
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: color2,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10.0),
                  ),
                  minimumSize: const Size(double.infinity, 55.0),
                ),
                child: Text('UPDATE DETAILS',
                    style: GoogleFonts.montserrat(
                        color: Colors.white,
                        fontSize: 15,
                        fontWeight: FontWeight.w500)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
