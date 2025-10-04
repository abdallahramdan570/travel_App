import 'package:flutter/material.dart';
import 'package:travelapp/models/trips.dart';
import 'package:travelapp/screen/categoies.dart';
import 'package:travelapp/screen/favorites_screen.dart';
import 'package:travelapp/widgets/drawer.dart';

class TabsScreen extends StatefulWidget {
  final List<Trip> favoriteTrips;
  final Function removeItem; // استقبلنا removeItem هنا

  TabsScreen(this.favoriteTrips, this.removeItem);

  @override
  State<TabsScreen> createState() => _TabsScreenState();
}

class _TabsScreenState extends State<TabsScreen> {
  int _selectedPageIndex = 0;
  late List<Map<String, Object>> pages;

  void _SelectPage(int index) {
    setState(() {
      _selectedPageIndex = index;
    });
  }

  @override
  void initState() {
    pages = [
      {
        'page': homepage(),
        'title': "Categories",
      },
      {
        'page': FavoritesScreen(widget.favoriteTrips, widget.removeItem),
        'title': "Your Favorites",
      },
    ];
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(pages[_selectedPageIndex]['title'] as String),
      ),
      drawer: AppDrawer(),
      body: pages[_selectedPageIndex]['page'] as Widget,
      bottomNavigationBar: BottomNavigationBar(
        onTap: _SelectPage,
        backgroundColor: Colors.blue,
        selectedItemColor: Colors.black,
        unselectedItemColor: Colors.white,
        currentIndex: _selectedPageIndex,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.dashboard),
            label: "Categories",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.star),
            label: "Favorites",
          ),
        ],
      ),
    );
  }
}
