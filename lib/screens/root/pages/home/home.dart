import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:line_awesome_flutter/line_awesome_flutter.dart';
import 'package:vidalossa/coponents/elevatedButton.dart';
import 'package:vidalossa/screens/root/pages/home/promotion.dart';
import 'package:vidalossa/utils/custum_theme.dart';
import '../../../../models/product.dart';
import '../Categories/ProductsTypes/electronics.dart';
import '../Categories/ProductsTypes/houses.dart';
import '../Categories/ProductsTypes/men_style.dart';
import '../Categories/ProductsTypes/sport_articles.dart';
import '../Categories/ProductsTypes/video_games.dart';
import '../search/SearchScreen.dart';
import 'discount.dart';
import 'viewAll.dart';
import '../../../../coponents/scrollList.dart';

TextEditingController searchCrtl = TextEditingController();
FocusNode searchNode = FocusNode();

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  Future<List<Product>>? products;

  final data = [1, 2];

  String? searchKey;

  Stream? streamQuery;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: CustumTheme.BgightTeal,
      body: Padding(
        padding: EdgeInsets.all(10),
        child: SingleChildScrollView(
          child: Column(
            children: [
              SearchBar(
                leading: const Icon(
                  LineAwesomeIcons.search,
                  color: Colors.black,
                ),
                onChanged: (value) {
                  setState(() {
                    searchKey = value;
                    streamQuery = FirebaseFirestore.instance
                        .collection('product')
                        .where('title', isGreaterThanOrEqualTo: searchKey)
                        .where('title', isLessThan: searchKey! + 'z')
                        .snapshots();
                  });
                },
                onTap: () {
                  Navigator.push(context,
                      MaterialPageRoute(builder: (context) => SearchScreen()));
                },
                elevation: MaterialStateProperty.all<double>(0),
                shape: MaterialStateProperty.all(RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15))),
                focusNode: searchNode,
                controller: searchCrtl,
                hintText: "Search",
                hintStyle: MaterialStateProperty.all<TextStyle>(
                    const TextStyle(fontSize: 15, color: Colors.black)),
                backgroundColor:
                    MaterialStateProperty.all<Color>(CustumTheme.lightTeal),
                constraints: const BoxConstraints(maxHeight: 45),
              ),
              SizedBox(height: 20),
              Discount(
                containerColor: Color(0xFFD17E7E),
                poucentage: " 50 % ",
                image: "assets/images/promo.png",
                promo: "Get the special discount",
                container2Color: Color(0xFFD99B9B),
              ),
              SizedBox(height: 7.7),
              Padding(
                padding: EdgeInsets.all(10),
                child: Align(
                  alignment: Alignment.bottomLeft,
                  child: Text(
                    "Recently views",
                    style: TextStyle(color: Colors.black, fontSize: 15),
                  ),
                ),
              ),
              SizedBox(height: 7.7),
              Container(
                height: 70,
                child: Stack(children: [
                  ListView(
                    physics: BouncingScrollPhysics(),
                    scrollDirection: Axis.horizontal,
                    children: const [
                      ScrollList(
                        string: "Phones",
                        touch: ViewAll(),
                      ),
                      ScrollList(
                        string: "Electronics",
                        touch: Electronics(),
                      ),
                      ScrollList(
                        string: "Men Style",
                        touch: MenStyle(),
                      ),
                      ScrollList(
                        string: "Sport Articles",
                        touch: SportArticles(),
                      ),
                    ],
                  )
                ]),
              ),
              Padding(
                padding: EdgeInsets.all(10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Popular",
                      style: TextStyle(color: Colors.black, fontSize: 20),
                    ),
                    TextButton(onPressed: () {}, child: Text(''))
                  ],
                ),
              ),
              SizedBox(
                height: 130,
                child: Stack(children: [
                  ListView(
                    physics: const BouncingScrollPhysics(),
                    scrollDirection: Axis.horizontal,
                    children: const [
                      PrimeLIst(
                        touch: Houses(),
                        data:
                            "assets/images/kisspng-product-design-lighting-angle-philips-bulb-3d-model-free-5b723da22975b3.4917279515342135381698.png",
                        text: 'Reduction for Domotics',
                        textColor: Colors.black,
                        pourcentage: '27%',
                      ),
                      SizedBox(width: 10),
                      PrimeLIst(
                        touch: VideoGames(),
                        data:
                            "assets/images/kisspng-oculus-rift-virtual-reality-headset-htc-vive-oculu-vr-headset-5ab9e87a6558e8.9287833015221331144151.png",
                        text: 'Gaming for all',
                        textColor: Colors.white,
                        pourcentage: 'Up to 35%',
                      ),
                      SizedBox(width: 10),
                      PrimeLIst(
                        touch: Electronics(),
                        data:
                            "assets/images/kisspng-laptop-tablet-computer-computer-monitor-smartphone-smartphone-tablet-app-show-5a7db44239bd87.6150444015181875862365.png",
                        text: 'Last electronis ',
                        textColor: Colors.white,
                        pourcentage: 'Up to 35%',
                      ),
                    ],
                  )
                ]),
              ),
              const SizedBox(height: 25),
              Mainbutton(
                onTap: () {
                  Navigator.push(context,
                      MaterialPageRoute(builder: (builder) => const ViewAll()));
                },
                text: "View all products",
                btnColor: CustumTheme.Teal,
                loading: false,
              ),
              const SizedBox(height: 350),
            ],
          ),
        ),
      ),
    );
  }
}
