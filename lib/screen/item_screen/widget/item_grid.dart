import 'package:assignment5/model/search_model.dart';
import 'package:flutter/material.dart';
class ItemGrid extends StatelessWidget {
  final SearchModel searchPost;

  const ItemGrid({super.key,required this.searchPost});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Container(
        width: size.width*0.03,
        height: size.height*0.03,
      child: Image.network(
        searchPost.imageURL,
          fit: BoxFit.cover,
        ),
    );
  }
}
