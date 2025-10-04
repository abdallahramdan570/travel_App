


import 'package:flutter/material.dart';
import 'package:travelapp/models/trips.dart';
import 'package:travelapp/screen/Filters_Screen.dart';
import 'package:travelapp/screen/categoies.dart';
import 'package:travelapp/screen/category_trip_screen.dart';
import 'package:travelapp/screen/tabs_screen.dart';
import 'package:travelapp/screen/trip_details_screan.dart';
import 'package:travelapp/widgets/app_data.dart';

void main() {
  runApp(const TravelApp());
}

class TravelApp extends StatefulWidget {
  const TravelApp({super.key});

  @override
  State<TravelApp> createState() => _TravelAppState();
}

class _TravelAppState extends State<TravelApp> {
  Map<String, bool> filters = {
    'summer': false,
    'winter': false,
    'family': false,
  };

  List<Trip> availableTrips = Trips_data; // ✅ بقت من نوع Trip
List<Trip> favoriteTrips = [];

  void _changeFilters(Map<String, bool> filterData) {
    setState(() {
      filters = filterData;

      availableTrips = Trips_data.where((trip) {
        if (filters['summer'] == true && trip.isInSummer != true) {
          return false;
        }
        if (filters['winter'] == true && trip.isInWinter != true) {
          return false;
        }
        if (filters['family'] == true && trip.isForFamilies != true) {
          return false;
        }
        return true;
      }).toList();
    });
  }
void mangleFavorites(String tripId) {
    final existingIndex =
        favoriteTrips.indexWhere((trip) => trip.id == tripId);
    if (existingIndex >= 0) {
      setState(() {
        favoriteTrips.removeAt(existingIndex);
      });
    } else {
      setState(() {
        favoriteTrips.add(
          Trips_data.firstWhere((trip) => trip.id == tripId),
        );
      });
    }
  }
  bool isFavorites(String id) {
    return favoriteTrips.any((trip) => trip.id == id);
  }

   

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      theme: ThemeData(
        primarySwatch: Colors.blue,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.blue,
          foregroundColor: Colors.white,
        ),
      ),

      routes: {
        "/": (context) => TabsScreen(favoriteTrips , mangleFavorites),
        CategoryTripScreen.routeNameScreen: (context) => CategoryTripScreen(
              availableTrips,
            ),
        TripDetailsScrean.screenRoute: (context) => TripDetailsScrean(mangleFavorites,isFavorites ),
        FiltersTrip.screenRoute: (context) => FiltersTrip(_changeFilters, filters),

      },
    );
  }
}


