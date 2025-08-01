import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class CallScreen extends StatelessWidget {
  final String phoneNumber = "tel:+911234567890";

  Future<void> _makeCall() async {
    if (await canLaunchUrl(Uri.parse(phoneNumber))) {
      await launchUrl(Uri.parse(phoneNumber));
    } else {
      throw 'Could not launch $phoneNumber';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Call")),
      body: Center(
        child: ElevatedButton(onPressed: _makeCall, child: Text("Call Now")),
      ),
    );
  }
}
