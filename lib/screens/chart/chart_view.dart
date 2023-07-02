import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:vidalossa/Payments/PaymentGateway.dart';
import 'package:vidalossa/widgets/elevatedButton.dart';
import 'package:vidalossa/models/cart.dart';
import 'package:vidalossa/screens/chart/list_card.dart';
import 'package:vidalossa/utils/custum_theme.dart';
import '../../widgets/loader.dart';
import '../../models/firestore.dart';
import '../../models/product.dart';
import '../product/productScreen.dart';

/* les images des elements du panier ne sont pas definis dans le modele.
au fait les seules elements presents dans la Bd sont le nombre de produits commandés
et l'!d du produit. lors de la recuperation, seule ces derniers sont retournés.
Ici la solution sera de fixer ce bug en integrant dans l'ajour les elements manquants */

/*******************/

class ChartView extends StatefulWidget {
  const ChartView({super.key});

  @override
  State<ChartView> createState() => _ChartViewState();
}

class _ChartViewState extends State<ChartView> {
  final carts = [1, 2];
  final user = FirebaseAuth.instance.currentUser;

  Future<List<Cart>>? cart;

  @override
  void initState() {
    cart = FirestoreUtil.getCart(user);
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
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios,
            color: Colors.black,
          ),
          onPressed: () {
            Navigator.of(context).pop();
          },
        ),
        title: const Text(
          "Cart",
          style: TextStyle(
              color: Colors.black, fontSize: 20, fontWeight: FontWeight.w700),
        ),
      ),
      body: FutureBuilder<List<Cart>>(
        future: cart,
        builder: (context, AsyncSnapshot<List<Cart>> snapshot) {
          if (snapshot.data != null && snapshot.data!.isEmpty) {
            return const Center(
                child: Icon(
              Icons.add_shopping_cart,
              size: 75,
              color: CustumTheme.lightTeal,
            ));
          } else {
            if (snapshot.hasData && snapshot.data != null) {
              return SingleChildScrollView(
                child: Column(
                  children: [
                    ListView.builder(
                      scrollDirection: Axis.vertical,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      padding: const EdgeInsets.symmetric(vertical: 30),
                      itemCount: carts.length,
                      itemBuilder: (context, index) {
                        return ListCard(
                          cart: snapshot.data![index],
                          onpressed: () {
                            onCardPressed(snapshot.data![index]);
                          },
                        );
                      },
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 30),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Divider(
                            height: 2,
                            color: CustumTheme.grey,
                            thickness: 2,
                          ),
                          Padding(
                            padding: const EdgeInsets.only(top: 20),
                            child: Row(
                              children: [
                                const Text(
                                  "Total : ",
                                  style: TextStyle(
                                      fontSize: 17,
                                      fontWeight: FontWeight.bold),
                                ),
                                const Spacer(),
                                Text(
                                  "${FirestoreUtil.getCartTotal(snapshot.data!).toString()} (USD)",
                                  style: const TextStyle(
                                      fontSize: 17,
                                      fontWeight: FontWeight.bold),
                                ),
                              ],
                            ),
                          )
                        ],
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          vertical: 20, horizontal: 30),
                      child: Mainbutton(
                        onTap: () {
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) =>
                                      const PaymentGateway('Payments')));
                        },
                        text: "CHECKOUT",
                        btnColor: CustumTheme.Teal,
                        loading: false,
                      ),
                    )
                  ],
                ),
              );
            }
          }
          return const Center(
            child: Loader(),
          );
        },
      ),
    );
  }
}
