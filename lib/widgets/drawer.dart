import 'package:flutter/material.dart';
import 'package:travelapp/screen/categoies.dart';
import 'package:travelapp/screen/Filters_Screen.dart';
import 'package:travelapp/screen/tabs_screen.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Column(
        children: [
          Container(
            height: 100,
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            alignment: Alignment.bottomLeft,
            color: Colors.amber,
            child: Text(
              "Travel App",
              style: TextStyle(
                fontWeight: FontWeight.w900,
                fontSize: 20,
                color: Colors.white,
              ),
            ),
          ),
          SizedBox(height: 20),

          BuildListTile("trips", Icons.card_travel, () {
            Navigator.of(context).pushReplacementNamed('/');
          }),
          BuildListTile("Filters", Icons.filter_list, () {
            Navigator.of(context).pushReplacementNamed(FiltersTrip.screenRoute);
          }),

        ],
      ),
    );
  }

  ListTile BuildListTile(String title, IconData icon, Function onTapHandler) {
    return ListTile(
      leading: Icon(icon, size: 26),
      title: Text(
        title,
        style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
      ),
      onTap: () {
        onTapHandler();
      },
    );
  }
}

















// Text("Travel App",style: TextStyle(fontWeight: FontWeight.w900,fontSize: 30,color: Colors.white),),