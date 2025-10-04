//

import 'package:flutter/material.dart';
import 'package:travelapp/models/trips.dart';
import 'package:travelapp/widgets/app_data.dart';
import 'package:travelapp/widgets/trip_item.dart';

class CategoryTripScreen extends StatefulWidget {
  static const routeNameScreen = "categoryTrip";
  final List<Trip> availableTrips;
  CategoryTripScreen(this.availableTrips);
  @override
  State<CategoryTripScreen> createState() => _CategoryTripScreenState();
}

class _CategoryTripScreenState extends State<CategoryTripScreen> {
  String? categorytitle;
  late List<Trip> displayTrips;
  var _loadedInitData = false;

  @override
  void didChangeDependencies() {
    if (!_loadedInitData) {
      final routeArgs =
          ModalRoute.of(context)!.settings.arguments as Map<String, String>;
      categorytitle = routeArgs['title'];
      final categoryid = routeArgs['id'];
      displayTrips = widget.availableTrips.where((trip) {
        return trip.categories.contains(categoryid);
      }).toList();
      _loadedInitData = true;
    }
    super.didChangeDependencies();
  }

  void _removeItem(String tripId) {
    setState(() {
      displayTrips.removeWhere((trip) => trip.id == tripId);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(categorytitle!)),
      body: ListView.builder(
        itemCount: displayTrips.length,
        itemBuilder: (context, index) {
          return TripItem(
            id: displayTrips[index].id,
            title: displayTrips[index].title,
            imageurl: displayTrips[index].imageUrl,
            duration: displayTrips[index].duration,
            tripType: displayTrips[index].tripType,
            season: displayTrips[index].season,
            //   removeItem: _removeItem, // هنا بيتبعت لفانكشن الحذف
          );
        },
      ),
    );
  }
}
