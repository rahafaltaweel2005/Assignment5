import 'package:flutter/material.dart';

import '../../../model/store_model.dart';

class HighlightsCard extends StatelessWidget {
  final StoreModel store;

  const HighlightsCard({super.key, required this.store});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Container(
      width: size.width * 0.2,
      padding: EdgeInsetsGeometry.only(left: 3, right: 3),
      child: Column(
        children: [
          Container(
            padding: EdgeInsets.all(5),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: Colors.grey,width: 3),
            ),
            child: CircleAvatar(
              backgroundImage: NetworkImage(store.ImageURL),
              maxRadius: 40,
            ),
          ),
          Text(store.userName),
        ],
      ),
    );
  }
}
