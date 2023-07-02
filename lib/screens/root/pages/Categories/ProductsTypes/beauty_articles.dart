import 'package:flutter/material.dart';
import '../../../../../widgets/Grid_card.dart';
import '../../../../../widgets/MyCustumAppBar.dart';
import '../../../../../widgets/loader.dart';
import '../../../../../models/firestore.dart';
import '../../../../../models/product.dart';
import '../../../../../utils/custum_theme.dart';
import '../../../../product/productScreen.dart';

class BeautyArticles extends StatefulWidget {
  const BeautyArticles({super.key});

  @override
  State<BeautyArticles> createState() => _BeautyArticlesState();
}

class _BeautyArticlesState extends State<BeautyArticles> {
  Future<List<Product>>? products;
  final GlobalKey<RefreshIndicatorState> _refreshIndicatorKey =
      GlobalKey<RefreshIndicatorState>();

  @override
  void initState() {
    products = FirestoreUtil.getBeautyArticlesProducts([]);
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
      appBar: myCustumAppBar(context),
      body: RefreshIndicator(
        key: _refreshIndicatorKey,
        color: Colors.black,
        backgroundColor: Colors.teal,
        onRefresh: () async {
          await products;
          return Future<void>.delayed(const Duration(seconds: 3));
        },
        child: Column(
          children: [
            Expanded(
              child: FutureBuilder<List<Product>>(
                future: products,
                builder: (context, AsyncSnapshot<List<Product>> snapshot) {
                  if (snapshot.hasData && snapshot.data != null) {
                    return GridView.builder(
                      itemCount: snapshot.data?.length,
                      padding: const EdgeInsets.symmetric(horizontal: 10),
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
          ],
        ),
      ),
    );
  }
}
