import 'package:e_commerce/models/cart_item_model.dart';
import 'package:hive_flutter/hive_flutter.dart';

class CartLocalDataSource {
  Future<void> saveProducts({required List<CartItemModel> cartItems}) async {
    final box = await Hive.openBox("shopping_cart");
    List<Map<dynamic, dynamic>> cartItemMaps = List.generate(cartItems.length, (
      index,
    ) {
      return cartItems[index].toMap();
    });
    await box.put("cart_list", cartItemMaps);
  }

  Future<List<CartItemModel>> getProductsToShowInCart() async {
    final box = await Hive.openBox("shopping_cart");
    final data = await box.get("cart_list");
    print(data);
    if (data != null) {
      List<CartItemModel> cartItems = List.generate(data.length, (index) {
        return CartItemModel.fromMap(data[index]);
      });
      print(cartItems);
      return cartItems;
    } else {
      return [];
    }
  }
}
