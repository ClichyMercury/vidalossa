import 'package:flutter/material.dart';
import '../screens/chart/chart_view.dart';
import '../screens/chat/chat_screen.dart';
import '../utils/custum_theme.dart';

AppBar myCustumAppBar(context) {
  return AppBar(
    leading: IconButton(
        onPressed: () {
          Navigator.push(
              context, MaterialPageRoute(builder: (builder) => ChatScreen()));
        },
        icon: const Icon(
          Icons.message,
          color: Colors.black,
        )),
    title: Image.asset(
        "assets/images/LogoSample_ByTailorBrands-removebg-preview (1).png"),
    centerTitle: true,
    backgroundColor: CustumTheme.BgightTeal,
    elevation: 0,
    actions: [
      IconButton(
          onPressed: () {
            Navigator.push(context,
                MaterialPageRoute(builder: (builder) => const ChartView()));
          },
          icon: const Icon(
            Icons.shopping_cart,
            color: Colors.black,
          ))
    ],
  );
}
