import 'package:flutter/material.dart';
import 'package:travelapp/widgets/drawer.dart';

class FiltersTrip extends StatefulWidget {
  
  static const screenRoute = "filters";

  final Function saveFilters;
  final Map<String, bool> filters;

   FiltersTrip(this.saveFilters, this.filters, {super.key});
  @override
  State<FiltersTrip> createState() => _FiltersTripState();
}

class _FiltersTripState extends State<FiltersTrip> {

  var  InSummer=false;
  var InWinter= false;
  var ForFamilies= false;

@override
  void initState() {
    InSummer=widget.filters['summer']!;
    InWinter=widget.filters['winter']!; 
    ForFamilies=widget.filters['family']!;
    

    super.initState();
  }

  @override

  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Your Filters"),
      actions: [
        IconButton(
         
         
          
         icon: Icon(Icons.save_sharp),
          onPressed: (){
            final selectedFilters={
              'summer':InSummer,
              'winter':InWinter,
              'family':ForFamilies,
            };
            widget.saveFilters(selectedFilters);
          }
          
          )
      ],
      ), drawer:AppDrawer() ,
      body:ListView(
      
        children: [
          
          buildSwitchListTile("In Summer", "Only include summer trips",
          InSummer, (newValue){
            setState(() {
              InSummer=newValue;
            });
          }),
          buildSwitchListTile("In Winter", "Only include winter trips",
          InWinter, 
          (newValue){
            setState(() {
              InWinter=newValue;
            });
          }),
          buildSwitchListTile("For Families", "Only include family trips",
          ForFamilies, (newValue){
            setState(() {
              ForFamilies=newValue;
            });
          }),
          
        ],
      )


      );
  }
  Widget buildSwitchListTile(String title,String description,
  var currentValue,Function(bool) updateValue){
    return SwitchListTile(
      title: Text(title),
      value: currentValue, 
      subtitle: Text(description), 
      onChanged: updateValue 
      );
  }
}