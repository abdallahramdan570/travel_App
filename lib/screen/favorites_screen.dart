// 



import 'package:flutter/material.dart';
import 'package:travelapp/models/trips.dart';
import 'package:travelapp/widgets/trip_item.dart';

class FavoritesScreen extends StatelessWidget {
  final List<Trip> favoriteTrips;
  final Function removeItem;

  const FavoritesScreen(this.favoriteTrips, this.removeItem, {super.key});

  @override
  Widget build(BuildContext context) {
    if (favoriteTrips.isEmpty) {
      return Center(
        child: Text("You do not have any favorite trips added."),
      );
    } else {
      return ListView.builder(
        itemCount: favoriteTrips.length,
        itemBuilder: (context, index) {
          return TripItem(
            id: favoriteTrips[index].id,
            title: favoriteTrips[index].title,
            imageurl: favoriteTrips[index].imageUrl,
            duration: favoriteTrips[index].duration,
            tripType: favoriteTrips[index].tripType,
            season: favoriteTrips[index].season,
           // removeItem: () => removeItem(favoriteTrips[index].id),
          );
        },
      );
    }
  }
}
