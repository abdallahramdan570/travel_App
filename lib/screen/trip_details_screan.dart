import 'package:flutter/material.dart';
import 'package:travelapp/models/trips.dart';
import 'package:travelapp/widgets/Repeated_widget.dart';
import 'package:travelapp/widgets/app_data.dart';

class TripDetailsScrean extends StatelessWidget {
 
  static const screenRoute = "tripDetails";
  final Function mangleFavorites;

  final Function isFavorites;

  TripDetailsScrean(this.mangleFavorites, this.isFavorites);

  @override
  Widget build(BuildContext context) {
    final tripId = ModalRoute.of(context)!.settings.arguments as String;
    final selectedTrip = Trips_data.firstWhere((trip) => trip.id == tripId);

    return Scaffold(
      appBar: AppBar(title: Text(selectedTrip.title)),
      body: Container(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Container(
                height: 300,
                width: double.infinity,
                child: Image.network(selectedTrip.imageUrl, fit: BoxFit.cover),
              ),
          
              repeatedWidget("Activities"),
              buildListViewContainer(
                ListView.builder(
                  itemCount: selectedTrip.activities.length,
                  itemBuilder: (context, index) => Card(
                    elevation: 0.5,
                    child: Padding(
                      padding:
                          const EdgeInsets.symmetric(vertical: 5, horizontal: 10),
                      child: Text(selectedTrip.activities[index]),
                    ),
                  ),
                ),
              ),
              repeatedWidget("Program"),
              buildListViewContainer(
                ListView.builder(
                  itemCount: selectedTrip.program.length,
                  itemBuilder: (context, index) => Column(
                    children: [
                      ListTile(
                        leading: CircleAvatar(
                          child: Text("day ${(index + 1)}"),
                        ),
                        title: Text(selectedTrip.program[index]),
                      ),
                      Divider( 
                        color: Colors.grey,
                        thickness: 2,
                        indent: 20,
                        endIndent: 20,
                      ),
                    ],
                  ),
                ),
              ),

              SizedBox(height: 100),
            ],
          ),
        ),
      ),
        floatingActionButton: FloatingActionButton(
          child: Icon(
            isFavorites(tripId) ? Icons.star : Icons.star_border,
          ),

        
          onPressed: ()  => mangleFavorites(tripId),
          
          
      ),
      
    );
  }
}

Widget buildListViewContainer(Widget child) {
  return Container(
    decoration: BoxDecoration(
      color: Colors.white,
      border: Border.all(color: Colors.grey),
      borderRadius: BorderRadius.circular(10),
    ),
    width: double.infinity,
    margin: EdgeInsets.all(15),
    height: 200,
    child: child,
  );
}
