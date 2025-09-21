import 'package:flutter/material.dart';
import 'package:sm_technology/screens/home/counter_screen_tab.dart';
import 'package:sm_technology/screens/home/home_screen_tab.dart';

class MainHome extends StatefulWidget {
  const MainHome({super.key});

  @override
  State<MainHome> createState() => _MainHomeState();
}

class _MainHomeState extends State<MainHome> {
  int myindex = 0;

  List<Widget> widgetlist = [HomeScreenTab(), CounterScreenTab()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Main Home', style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: IndexedStack(children: widgetlist, index: myindex),

      // bottom nav bar
      bottomNavigationBar: BottomNavigationBar(
        onTap: (index) {
          setState(() {
            myindex = index;
          });
        },
        currentIndex: myindex,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'home'),
          BottomNavigationBarItem(
            icon: Icon(Icons.countertops_outlined),
            label: 'counter',
          ),
        ],
      ),
    );
  }
}
