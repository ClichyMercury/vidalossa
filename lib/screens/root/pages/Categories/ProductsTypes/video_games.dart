import 'package:flutter/material.dart';
import '../../../../../coponents/Grid_card.dart';
import '../../../../../coponents/loader.dart';
import '../../../../../models/firestore.dart';
import '../../../../../models/product.dart';
import '../../../../../utils/custum_theme.dart';
import '../../../../chart/chart_view.dart';
import '../../../../chat/chat_screen.dart';
import '../../../../product/productScreen.dart';

class VideoGames extends StatefulWidget {
  const VideoGames({super.key});

  @override
  State<VideoGames> createState() => _VideoGamesState();
}

class _VideoGamesState extends State<VideoGames> {
  Future<List<Product>>? products;
  final GlobalKey<RefreshIndicatorState> _refreshIndicatorKey =
      GlobalKey<RefreshIndicatorState>();

  @override
  void initState() {
    products = FirestoreUtil.getVideoGamesProducts([]);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    onCardPressed(Product product) {
      Navigator.push(
          context,
          MaterialPageRoute(
              builder: (builder) => ProductScreen(product: product)));
    }

    return Scaffold(
      backgroundColor: CustumTheme.BgightTeal,
      appBar: AppBar(
        leading: IconButton(
            onPressed: () {
              Navigator.push(context,
                  MaterialPageRoute(builder: (builder) => ChatScreen()));
            },
            icon: Icon(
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
              icon: Icon(
                Icons.shopping_cart,
                color: Colors.black,
              ))
        ],
      ),
      body: RefreshIndicator(
        key: _refreshIndicatorKey,
        color: Colors.black,
        backgroundColor: Colors.teal,
        onRefresh: () async {
          await products;
          return Future<void>.delayed(const Duration(seconds: 3));
        },
        child: Center(
          child: Expanded(
            child: FutureBuilder<List<Product>>(
              future: products,
              builder: (context, AsyncSnapshot<List<Product>> snapshot) {
                if (snapshot.hasData && snapshot.data != null) {
                  return GridView.builder(
                    itemCount: snapshot.data?.length,
                    padding: EdgeInsets.symmetric(horizontal: 10),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            mainAxisSpacing: 10,
                            crossAxisSpacing: 10),
                    itemBuilder: (BuildContext context, int index) {
                      return Gridcard(
                          product: snapshot.data![index],
                          index: index,
                          onpressed: (() {
                            onCardPressed(snapshot.data![index]);
                          }));
                    },
                  );
                } else {
                  return const Center(
                    child: Loader(),
                  );
                }
              },
            ),
          ),
        ),
      ),
    );
  }
}
