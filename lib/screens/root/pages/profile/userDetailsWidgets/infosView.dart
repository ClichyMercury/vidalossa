import 'package:flutter/material.dart';

import '../../../../../utils/custum_theme.dart';

class InfosView extends StatefulWidget {
  const InfosView({super.key});

  @override
  State<InfosView> createState() => _InfosViewState();
}

class _InfosViewState extends State<InfosView> {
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
              "Informations",
              style: TextStyle(color: Colors.black, fontSize: 35),
            ),
          ),
          SizedBox(height: 25),
        ],
      ),
    );
  }
}
