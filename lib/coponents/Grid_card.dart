import 'package:flutter/material.dart';
import 'package:vidalossa/utils/custum_theme.dart';

import '../models/product.dart';

// ignore: must_be_immutable
class Gridcard extends StatefulWidget {
  Gridcard(
      {super.key,
      required this.index,
      required this.onpressed,
      required this.product});

  final int index;
  final void Function() onpressed;
  final Product product;
  bool favorite = false;

  @override
  State<Gridcard> createState() => _GridcardState();
}

class _GridcardState extends State<Gridcard> {
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          margin: widget.index % 2 == 0
              ? const EdgeInsets.only(left: 12)
              : const EdgeInsets.only(right: 12),
          decoration: BoxDecoration(
              border: Border.all(color: CustumTheme.Teal, width: 1.0),
              color: CustumTheme.lightTeal,
              borderRadius: BorderRadius.all(Radius.circular(25))),
          child: GestureDetector(
            onTap: widget.onpressed,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(25),
              child: Column(children: [
                Expanded(
                  flex: 2,
                  child: SizedBox(
                    width: double.infinity,
                    child: Hero(
                      tag: widget.product.image,
                      child: Image.network(
                        widget.product.image,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
                Expanded(
                    child: Center(
                  child: Column(
                    children: [
                      Padding(
                        padding: EdgeInsets.symmetric(vertical: 4),
                        child: Text(
                          widget.product.title,
                          style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              overflow: TextOverflow.ellipsis),
                        ),
                      ),
                      Text(
                        '\$ ${widget.product.price}',
                        style: const TextStyle(
                            fontSize: 17, fontWeight: FontWeight.w900),
                      )
                    ],
                  ),
                ))
              ]),
            ),
          ),
        ),
        Padding(
            padding: widget.index % 2 == 0
                ? const EdgeInsets.fromLTRB(10, 0, 0, 0)
                : const EdgeInsets.all(0),
            child: IconButton(
              onPressed: () {
                setState(() {
                  widget.favorite = !widget.favorite;
                });
              },
              icon: widget.favorite
                  ? const Icon(
                      Icons.favorite,
                      color: Colors.red,
                      size: 20,
                    )
                  : const Icon(
                      Icons.favorite_border,
                      color: Colors.black,
                      size: 20,
                    ),
            ))
      ],
    );
  }
}
