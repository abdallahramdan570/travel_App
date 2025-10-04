
import 'package:flutter/material.dart';

class repeatedWidget extends StatelessWidget {
  
  String Title = "Activities";
repeatedWidget( this.Title );
  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.centerLeft,
      padding: EdgeInsets.all(10),
      child: Text(
        Title,
        style: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: Colors.blue,
        ),
      ),
    );
  }
}
