import 'package:flutter/material.dart';
import 'package:travelapp/screen/category_trip_screen.dart';

class CategoiesItem extends StatelessWidget {
  final String id;
  final String title;
  final String imageurl;
  CategoiesItem({
    super.key,
    required this.id,
    required this.title,
    required this.imageurl,
  });
  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(15),
      splashColor: Theme.of(context).primaryColor,
      onTap: () {
        Navigator.pushNamed(
          context,
          CategoryTripScreen.routeNameScreen,
          arguments: {'id': id, 'title': title},
        );
      },
      child: Stack(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(15),
            child: Image.network(
              imageurl,
              fit: BoxFit.cover,
              width: double.infinity,
              height: double.infinity,
            ),
          ),
          Container(
            alignment: Alignment.center,
            width: double.infinity,
            height: double.infinity,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15),
              color: Colors.black.withValues(alpha: 0.4),
            ),
            child: Text(
              title,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.white,
                fontSize: 25,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
