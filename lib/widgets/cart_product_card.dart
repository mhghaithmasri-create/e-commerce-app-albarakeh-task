import 'package:e_commerce/blocs/cart_bloc/cart_bloc.dart';
import 'package:e_commerce/models/cart_item_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:e_commerce/views/details_view.dart';

class CartProductCard extends StatelessWidget {
  final CartItemModel cartItem;
  const CartProductCard({Key? key, required this.cartItem}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => DetailsView(product: cartItem.product),
          ),
        );
      },
      child: Card(
        elevation: 4,
        margin: EdgeInsets.all(8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                SizedBox(
                  width: 100,
                  height: 60,
                  child: Image.network(
                    cartItem.product.thumbnail,
                    fit: BoxFit.contain,
                  ),
                ),
                SizedBox(width: 20),

                Column(
                  children: [
                    IconButton(
                      onPressed: () {
                        context.read<CartBloc>().add(
                          AddToCart(cartItemModel: cartItem),
                        );
                      },
                      icon: Icon(Icons.add),
                    ),
                    Text(
                      cartItem.quantity.toString(),
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    IconButton(
                      onPressed: () {
                        context.read<CartBloc>().add(
                          RemoveFromCart(cartItemModel: cartItem),
                        );
                      },
                      icon: Icon(Icons.remove),
                    ),
                  ],
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    cartItem.product.title,
                    style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold),
                    maxLines: 1,
                  ),
                  SizedBox(height: 4),
                  SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "\$${cartItem.product.price.toString()}",
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                          color: Colors.green,
                        ),
                      ),
                      Text(
                        "Total: \$${(cartItem.product.price * cartItem.quantity).toString()}",
                        style: TextStyle(
                          fontSize: 8,
                          fontWeight: FontWeight.bold,
                          color: Colors.blue,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
