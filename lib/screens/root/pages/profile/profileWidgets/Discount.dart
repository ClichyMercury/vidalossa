import 'package:flutter/material.dart';

import '../../../../../utils/custum_theme.dart';

class Discount extends StatefulWidget {
  const Discount({super.key});

  @override
  State<Discount> createState() => _DiscountState();
}

class _DiscountState extends State<Discount> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: CustumTheme.BgightTeal,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Text(
              "Discount",
              style: TextStyle(color: Colors.black, fontSize: 35),
            ),
          ),
          SizedBox(height: 25),
        ],
      ),
    );
  }
}
