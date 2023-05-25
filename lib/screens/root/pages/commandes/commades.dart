import "package:flutter/material.dart";
import 'package:geolocator/geolocator.dart';
import "package:flutter_map/flutter_map.dart";
import 'package:line_awesome_flutter/line_awesome_flutter.dart';
import "package:latlong2/latlong.dart";
import "package:http/http.dart" as http;
import "dart:convert" as convert;
import 'dart:async';

class Commandes extends StatefulWidget {
  @override
  State<Commandes> createState() => _CommandesState();
}

class _CommandesState extends State<Commandes> {
  final String apiKey = "VOTRE_CLE_TOMTOM";
  late StreamSubscription<Position> subscription;
  //Stream<Position> listener = positionListener();
  double longitude = 5.352299;
  double latitude = -3.983548;
  LatLng tomtomHQ = new LatLng(5.352299, -3.983548);

  double destLong = 5.352275;
  double destLat = -3.983548;

  void getLocation() async {
    await Geolocator.checkPermission();
    await Geolocator.requestPermission();
    Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high);
    print("#############");
    print(position);
    setState(() {
      longitude = position.longitude;
      latitude = position.latitude;
      tomtomHQ = new LatLng(longitude, latitude);
    });
  }

  Stream<Position> positionListener() {
    const accuracy = LocationAccuracy.high;
    const distance = 10;
    const LocationSettings locationSettings =
        LocationSettings(accuracy: accuracy, distanceFilter: distance);
    return Geolocator.getPositionStream(locationSettings: locationSettings);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: Center(
            child: Stack(
          children: <Widget>[
            FlutterMap(
              options: MapOptions(center: tomtomHQ, zoom: 10.5),
              layers: [
                TileLayerOptions(
                  urlTemplate: "https://api.tomtom.com/map/1/tile/basic/main/"
                      "{z}/{x}/{y}.png?key=VOTRE_CLE_TOMTOM",
                  additionalOptions: {"apiKey": apiKey},
                ),
                MarkerLayerOptions(
                  markers: [
                    Marker(
                      rotateAlignment: Alignment.center,
                      rotate: true,
                      width: 40.0,
                      height: 40.0,
                      point: LatLng(latitude, longitude),
                      builder: (BuildContext context) => const Icon(
                          LineAwesomeIcons.location_arrow,
                          size: 40.0,
                          color: Colors.black),
                    ),
                    Marker(
                      rotateAlignment: Alignment.center,
                      rotate: true,
                      width: 40.0,
                      height: 40.0,
                      point: LatLng(destLat, destLong),
                      builder: (BuildContext context) => const Icon(
                          Icons.location_on,
                          size: 40.0,
                          color: Colors.black),
                    ),
                  ],
                ),
              ],
            ),
            Container(
                padding: EdgeInsets.all(20),
                alignment: Alignment.bottomLeft,
                child: Image.asset(
                  "assets/images/tt_logo.png",
                  width: 30,
                  height: 30,
                ))
          ],
        )),
        floatingActionButtonLocation: FloatingActionButtonLocation.endTop,
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            getLocation();
          },
          backgroundColor: Colors.teal,
          child: const Icon(
            LineAwesomeIcons.search_location,
            color: Colors.black,
          ),
        ),
      ),
    );
  }

  Future<http.Response> getCopyrightsJSONResponse() async {
    var url = "https://api.tomtom.com/map/1/copyrights.json?key=$apiKey";
    var response = await http.get(Uri.parse(url));
    return response;
  }

  String parseCopyrightsResponse(http.Response response) {
    if (response.statusCode == 200) {
      StringBuffer stringBuffer = StringBuffer();
      var jsonResponse = convert.jsonDecode(response.body);
      parseGeneralCopyrights(jsonResponse, stringBuffer);
      parseRegionsCopyrights(jsonResponse, stringBuffer);
      return stringBuffer.toString();
    }
    return "Can't get copyrights";
  }

  void parseRegionsCopyrights(jsonResponse, StringBuffer sb) {
    List<dynamic> copyrightsRegions = jsonResponse["regions"];
    copyrightsRegions.forEach((element) {
      sb.writeln(element["country"]["label"]);
      List<dynamic> cpy = element["copyrights"];
      cpy.forEach((e) {
        sb.writeln(e);
      });
      sb.writeln("");
    });
  }

  void parseGeneralCopyrights(jsonResponse, StringBuffer sb) {
    List<dynamic> generalCopyrights = jsonResponse["generalCopyrights"];
    generalCopyrights.forEach((element) {
      sb.writeln(element);
      sb.writeln("");
    });
    sb.writeln("");
  }
}
