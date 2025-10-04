import 'package:flutter/material.dart';
import 'package:travelapp/models/trips.dart';
import 'package:travelapp/screen/categoies.dart';
import 'package:travelapp/screen/category_trip_screen.dart';
import 'package:travelapp/screen/trip_details_screan.dart';

class TripItem extends StatelessWidget {
  final String id;
  final String title;
  final String imageurl;
  final int duration;
  final TripType tripType;
  final Season season;
 // final Function removeItem;
  TripItem({
    required this.id,
    required this.title,
    required this.imageurl,
    required this.duration,
    required this.tripType,
    required this.season,
   // required this.removeItem,
  });

  String get seasonText {
    switch (season) {
      case Season.Winter:
        return 'Winter';

      case Season.Spring:
        return 'Spring';
      case Season.Summer:
        return 'Summer';
      case Season.Autumn:
        return 'Autumn';
      default:
        return 'Unknown';
    }
  }

  String get tripTypeText {
    switch (tripType) {
      case TripType.Exploration:
        return 'Exploration';
      case TripType.Recovery:
        return 'Recovery';
      case TripType.Activities:
        return 'Activities';
      case TripType.Therapy:
        return 'Therapy';
      default:
        return 'Unknown';
    }
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.of(context)
            .pushNamed(TripDetailsScrean.screenRoute, arguments: id)
            .then((result) {
              if (result != null) {
           //     removeItem( result);
              }
            });
      },

      child: Card(
        child: Column(
          children: [
            Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(20),
                    topRight: Radius.circular(20),
                  ),
                  child: Image.network(
                    imageurl,
                    height: 250,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),

                Container(
                  height: 250,
                  alignment: Alignment.bottomLeft,
                  padding: EdgeInsets.symmetric(vertical: 10, horizontal: 20),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(20),
                      topRight: Radius.circular(20),
                    ),
                    gradient: LinearGradient(
                      begin: Alignment.bottomCenter,
                      end: Alignment.topCenter,

                      colors: [
                        Colors.black.withValues(alpha: 0.7),
                        Colors.transparent,
                      ],
                      stops: [0.0, 0.3],
                    ),
                  ),
                  child: Text(
                    title,
                    //textAlign: TextAlign.center,
                    //overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      overflow: TextOverflow.fade,
                    ),
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Row(
                    children: [
                      Icon(Icons.today, color: Colors.orangeAccent),
                      SizedBox(width: 6),
                      Text('$duration days'),
                    ],
                  ),

                  Row(
                    children: [
                      Icon(Icons.wb_sunny, color: Colors.orangeAccent),
                      SizedBox(width: 6),
                      Text(seasonText),
                    ],
                  ),

                  Row(
                    children: [
                      Icon(Icons.family_restroom, color: Colors.orangeAccent),
                      SizedBox(width: 6),
                      Text(tripTypeText),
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
