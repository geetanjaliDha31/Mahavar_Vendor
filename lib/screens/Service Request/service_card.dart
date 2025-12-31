import 'package:flutter/material.dart';
import 'package:mahavar_vendor/constants.dart';
import 'package:mahavar_vendor/http/http.dart';
import 'package:mahavar_vendor/screens/Refer%20Customer/edit_details.dart';

class ServiceCard extends StatefulWidget {
  final Map<String, dynamic> data;
  const ServiceCard({
    super.key,
    required this.data,
  });

  @override
  State<ServiceCard> createState() => _ServiceCardState();
}

class _ServiceCardState extends State<ServiceCard> {
  Color mainColor = green;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {},
      child: Column(
        children: [
        
          SizedBox(
            height: 90,
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    height: 150,
                    padding: const EdgeInsets.fromLTRB(20, 10, 20, 10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                          height: 25,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                widget.data['customer_name'],
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: Colors.black,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              PopupMenuButton<int>(
                                iconSize: 20,
                                padding: const EdgeInsets.all(0),
                                onSelected: (item) {
                                  if (item == 0) {
                                    Navigator.of(context).push(
                                      MaterialPageRoute(
                                        builder: (context) =>
                                            EditDetails(data: widget.data,),
                                      ),
                                    );
                                  } else if (item == 1) {
                                    HttpApiCall().cancelServiceRequest(
                                      context,
                                      {
                                        'calls_id': widget.data['calls_id'],
                                      },
                                    );
                                  }
                                },
                                itemBuilder: (context) => [
                                  const PopupMenuItem<int>(
                                    value: 0,
                                    child: Text('Edit Service Request'),
                                  ),
                                  const PopupMenuItem<int>(
                                    value: 1,
                                    child: Text('Cancel Request'),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(
                          height: 2,
                        ),
                        RichText(
                          text: TextSpan(
                            style: DefaultTextStyle.of(context).style,
                            children: <TextSpan>[
                              const TextSpan(
                                text: 'Mobile No: ',
                                style: TextStyle(
                                  fontWeight: FontWeight.w600,
                                  fontSize: 12,
                                ),
                              ),
                              TextSpan(
                                text: widget.data['mobile_no'],
                                style: const TextStyle(
                                  fontWeight: FontWeight.w400,
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(
                          height: 5,
                        ),
                        RichText(
                          text: TextSpan(
                            style: DefaultTextStyle.of(context).style,
                            children: <TextSpan>[
                              const TextSpan(
                                text: 'Service Date & Time: ',
                                style: TextStyle(
                                  fontWeight: FontWeight.w600,
                                  fontSize: 12,
                                ),
                              ),
                              TextSpan(
                                text: widget.data['date'],
                                style: const TextStyle(
                                  fontWeight: FontWeight.w400,
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                )
              ],
            ),
          ),
          Divider(
            color: color3,
            height: 0,
          ),
        ],
      ),
    );
  }
}
