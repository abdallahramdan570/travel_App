import 'package:flutter/material.dart';
import 'package:travelapp/widgets/app_data.dart';
import 'package:travelapp/widgets/categoies_item.dart';

class homepage extends StatelessWidget {
  const homepage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body: Padding(
        padding: const EdgeInsets.all(19.0),
        child: GridView(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2, // عدد الأعمدة في الشبكة
          mainAxisExtent: 200, // ارتفاع كل عنصر في الشبكة
          childAspectRatio:7/8, // نسبة العرض إلى الارتفاع لكل عنصر في الشبكة,
          mainAxisSpacing: 10, // المسافة بين الصفوف
          crossAxisSpacing: 10, // المسافة بين الأعمدة),
           ),
          children: 
            Categories_data.map((catageryData)=> 
             CategoiesItem(
              title: catageryData.title, 
              imageurl: catageryData.imageUrl 
              , id: catageryData.id))     
            .toList(
          
        ),
      )
      )// GridView.builder(gridDelegate: gridDelegate, itemBuilder: itemBuilder)
    );
  }
}
