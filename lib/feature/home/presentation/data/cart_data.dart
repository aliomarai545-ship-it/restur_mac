import 'package:restur_mac/feature/home/presentation/models/item_models.dart';

class CartData {
  final ItemModels items;
  int count;

  static List<CartData> myItems = [];

  CartData({
    required this.items,
    required this.count,
  });

  static void additem(ItemModels items, int count) {

  for (int i = 0; i < myItems.length; i++) {

    if (myItems[i].items.title == items.title) {
      myItems[i].count++;
      return;
    }

  }

  myItems.add(CartData(items: items, count: count));
}
}