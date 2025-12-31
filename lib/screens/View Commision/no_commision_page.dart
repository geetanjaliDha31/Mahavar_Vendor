import 'package:flutter/material.dart';
import 'package:mahavar_vendor/constants.dart';

class NoCommissionPage extends StatefulWidget {
  const NoCommissionPage({super.key});

  @override
  State<NoCommissionPage> createState() => _NoCommissionPageState();
}

class _NoCommissionPageState extends State<NoCommissionPage> {
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Center(
          child: Container(
            height: 250,
            width: 250,
            alignment: Alignment.center,
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/add_machine.png'),
                fit: BoxFit.contain,
              ),
            ),
          ),
        ),
        // SizedBox(
        //   height: 15,
        // ),
        Text(
          "No commissions credited yet",
          style: TextStyle(
              color: color2, fontWeight: FontWeight.w600, fontSize: 15),
        ),

        const SizedBox(
          height: 25,
        ),
      ],
    );
  }
}
