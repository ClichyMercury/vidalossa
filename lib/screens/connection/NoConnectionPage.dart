import 'package:flutter/material.dart';
import 'package:line_awesome_flutter/line_awesome_flutter.dart';
import 'package:vidalossa/utils/custum_theme.dart';

class NoConnection extends StatelessWidget {
  const NoConnection({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: CustumTheme.BgightTeal,
      body: Padding(
        padding: EdgeInsets.all(15),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              LineAwesomeIcons.wifi,
              size: 35,
            ),
            Text(
              "Please Check Your internet connection",
              style: TextStyle(color: CustumTheme.Teal, fontSize: 25),
            )
          ],
        ),
      ),
    );
  }
}
