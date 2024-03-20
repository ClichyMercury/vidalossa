import 'package:flutter/material.dart';
import '../../models/cart.dart';
import '../../utils/custum_theme.dart';

class ListCard extends StatelessWidget {
  const ListCard({super.key, required this.cart, required this.onpressed});
  final Cart cart;
  final void Function() onpressed;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 123,
      margin: EdgeInsets.fromLTRB(30, 0, 30, 30),
      decoration: BoxDecoration(
          border: Border.all(color: CustumTheme.Teal, width: 1.0),
          color: CustumTheme.lightTeal,
          borderRadius: BorderRadius.all(Radius.circular(25))),
      child: GestureDetector(
        onTap: onpressed,
        child: Center(
            child: ClipRRect(
          borderRadius: BorderRadius.circular(25),
          child: Row(
            children: [
              Expanded(
                  child: SizedBox(
                width: double.infinity,
                child: Image.network(
                  cart.image,
                  fit: BoxFit.cover,
                ),
              )),
              Expanded(
                  flex: 2,
                  child: Container(
                    margin: EdgeInsets.only(left: 10),
                    child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: EdgeInsets.only(bottom: 8),
                            child: Text(
                              cart.title,
                              style: TextStyle(
                                  fontSize: 12, fontWeight: FontWeight.bold),
                            ),
                          ),
                          Text(
                            "Qty: ${cart.count}",
                            style: TextStyle(color: Colors.grey.shade800),
                          ),
                          Text(
                            "USD ${cart.price}",
                            style: TextStyle(
                                fontSize: 17, fontWeight: FontWeight.w900),
                          )
                        ]),
                  ))
            ],
          ),
        )),
      ),
    );
  }
}
