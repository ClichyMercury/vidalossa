import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'dart:async';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/services.dart';
import 'package:line_awesome_flutter/line_awesome_flutter.dart';
import 'package:vidalossa/screens/connection/connectionStatusScreen.dart';
import 'package:vidalossa/screens/root/pages/Categories/category.dart';
import 'package:vidalossa/screens/root/pages/commandes/commades.dart';
import 'package:vidalossa/screens/root/pages/home/home.dart';
import 'package:vidalossa/screens/root/pages/profile/profile.dart';
import 'package:vidalossa/utils/custum_theme.dart';
import '../../widgets/MyCustumAppBar.dart';

class BaseApp extends StatefulWidget {
  const BaseApp({
    Key? key,
  }) : super(key: key);

  @override
  State<BaseApp> createState() => _BaseAppState();
}

class _BaseAppState extends State<BaseApp> {
  late StreamSubscription<List<ConnectivityResult>> _connectivitySubscription;
  List<ConnectivityResult> _connectionStatus = [ConnectivityResult.none];

  final navigationKey = GlobalKey<CurvedNavigationBarState>();
  int index = 0;

  int currentIndex = 0;

  final screens = [Home(), Category(), Commandes(), Profile()];

  void _setIndex(int index) {
    setState(() {
      currentIndex = index;
    });
  }

  @override
  void initState() {
    initConnectivity();
    _connectivitySubscription =
        Connectivity().onConnectivityChanged.listen(_updateConnectionStatus);
    super.initState();
  }

  Future<void> initConnectivity() async {
    List<ConnectivityResult> result;
    try {
      result = await Connectivity().checkConnectivity();
    } on PlatformException catch (e) {
      print('Error: $e');
      return;
    }

    if (!mounted) {
      return;
    }
    if (result == [ConnectivityResult.mobile] ||
        result == [ConnectivityResult.wifi] ||
        result == [ConnectivityResult.vpn]) {
      _updateConnectionStatus(result);
    }
  }

  Future<void> _updateConnectionStatus(List<ConnectivityResult> result) async {
    setState(() {
      _connectionStatus = result;
    });
  }

  @override
  void dispose() {
    _connectivitySubscription.cancel();
    super.dispose();
  }

  final items = <Widget>[
    const Icon(LineAwesomeIcons.home, size: 30),
    const Icon(Icons.list, size: 30),
    const Icon(
      LineAwesomeIcons.people_carry,
      size: 30,
    ),
    const Icon(Icons.person, size: 30),
  ];

  @override
  Widget build(BuildContext context) {
    if (_connectionStatus == [ConnectivityResult.none]) {
      return const ConnectionStatusScreen();
    } else {
      return Container(
        color: CustumTheme.BgightTeal,
        child: SafeArea(
          top: false,
          child: ClipRect(
            child: Scaffold(
              extendBody: true,
              appBar: myCustumAppBar(context),
              body: IndexedStack(
                index: currentIndex,
                children: screens,
              ),
              bottomNavigationBar: Theme(
                data: Theme.of(context).copyWith(
                  iconTheme: const IconThemeData(color: Colors.black),
                ),
                child: CurvedNavigationBar(
                  key: navigationKey,
                  color: CustumTheme.Teal,
                  buttonBackgroundColor: CustumTheme.lightTeal,
                  backgroundColor: Colors.transparent,
                  height: 60,
                  animationCurve: Curves.decelerate,
                  animationDuration: const Duration(milliseconds: 350),
                  index: currentIndex,
                  items: items,
                  onTap: (index) => _setIndex(index),
                ),
              ),
            ),
          ),
        ),
      );
    }
  }
}
