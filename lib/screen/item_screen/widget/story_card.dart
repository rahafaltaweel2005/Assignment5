import 'package:flutter/material.dart';

import '../../../model/store_model.dart';

class StoryCard extends StatelessWidget {
  final StoreModel store;

  const StoryCard({super.key, required this.store});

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
              image: DecorationImage(
                image: NetworkImage(
                  "https://i.pinimg.com/1200x/93/fd/ab/93fdab930ef564c052d2c4a55229680b.jpg",
                ),
                fit: BoxFit.cover,
              ),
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
