import 'package:flutter/material.dart';
import 'package:vidalossa/utils/custum_theme.dart';


class ConnectionStatusScreen extends StatelessWidget {
  const ConnectionStatusScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Center(
          child: Container(
            padding: const EdgeInsets.all(20),
            height: 330,
            width: MediaQuery.of(context).size.width,
            decoration: BoxDecoration(
                color: CustumTheme.BgightTeal,
                boxShadow: [
                  BoxShadow(
                      color: Colors.black.withOpacity(0.2),
                      offset: Offset.zero,
                      spreadRadius: 1,
                      blurStyle: BlurStyle.outer,
                      blurRadius: 4.0)
                ],
                borderRadius: BorderRadius.circular(12)),
            child: Column(
              children: [
                Icon(
                  Icons.wifi_off,
                  size: 200,
                  color: Colors.teal.shade300,
                ),
                 Text(
                  "No internet connection. Please check your connectivity and try again",
                  style: TextStyle(color: Colors.teal.shade300, fontSize: 20),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
