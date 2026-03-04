import 'package:assignment5/model/item_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
class Item extends StatelessWidget {
  final ItemModel item;
  const Item({super.key,required this.item});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Container(
      margin: EdgeInsets.all(4),
      padding: EdgeInsets.all(3),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.black12),
        borderRadius: BorderRadius.circular(2)
      ),
      child: Row(
        spacing: 4,
        children: [
         SvgPicture.asset(item.itemIcon),
          Text(item.itemName)
        ],
      ),
    );
  }
}
