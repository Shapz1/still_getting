import 'package:flutter/material.dart';
import 'package:still_getting/still_getting/home_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int currentTab = 0;

  List<Widget> pages = [
    HomeScreen(),
    Center(child:
    Text("Booking")),
    Center(child:
    Text("PT")),
    Center(child:
    Text("Workouts")),
    Center(child:
    Text("Account")),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: currentTab,
          children: pages,
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          border: Border(
            top: BorderSide(
              color: Colors.grey.shade300,
              width: 1,
            ),
          ),
        ),
        child: BottomNavigationBar(
          currentIndex: currentTab,
          onTap: (index) {
            setState(() {
              currentTab = index;
            });
        },
          type: BottomNavigationBarType.fixed,
          backgroundColor: Colors.white,
          selectedItemColor: Colors.teal,
          unselectedItemColor: Colors.grey,
          items: [
            BottomNavigationBarItem(
              icon: Icon(Icons.sentiment_satisfied_alt),
              label: "YOU",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.menu_book_outlined),
              label: "BOOKINGS",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.people_outline),
              label: "PT",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.fitness_center),
              label: "WORKOUTS",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.account_circle_outlined),
              label: "ACCOUNT",
            ),
          ],
        ),
      ),
    );
  }
}
