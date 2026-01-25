import 'package:flutter/material.dart';
import 'package:islami/views/hadeth_screen.dart';
import 'package:islami/views/quran_screen.dart';
import 'package:islami/views/radio_screen.dart';
import 'package:islami/views/sebha_screen.dart';
import 'package:islami/widgets/colors.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int selectedIndex = 0;

  List<Widget> screens = [
    QuranScreen(),
    HadethScreen(),
    SebhaScreen(),
    RadioScreen(),
    Center(child: Text('Time Screen')),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: screens[selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: AppColors.primaryColor,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.white,
        showUnselectedLabels: false,
        onTap: (value) => {
          setState(() {
            selectedIndex = value;
          }),
        },
        currentIndex: selectedIndex,
        items: [
          BottomNavigationBarItem(
            activeIcon: Container(
              width: 60,
              height: 35,
              decoration: BoxDecoration(
                color: Colors.brown[500],
                borderRadius: BorderRadius.circular(20),
              ),
              child: Center(
                child: Image.asset(
                  'assets/images/bottom_navigator/ic_quran_sel.png',
                ),
              ),
            ),
            icon: Image.asset('assets/images/bottom_navigator/ic_quran.png'),
            label: 'Quran',
          ),
          BottomNavigationBarItem(
            activeIcon: Container(
              width: 60,
              height: 35,
              decoration: BoxDecoration(
                color: Colors.brown[500],
                borderRadius: BorderRadius.circular(20),
              ),
              child: Center(
                child: Image.asset(
                  'assets/images/bottom_navigator/ic_hadeth_sel.png',
                ),
              ),
            ),
            icon: Image.asset('assets/images/bottom_navigator/ic_hadeth.png'),
            label: 'Hadeth',
          ),
          BottomNavigationBarItem(
            activeIcon: Container(
              width: 60,
              height: 35,
              decoration: BoxDecoration(
                color: Colors.brown[500],
                borderRadius: BorderRadius.circular(20),
              ),
              child: Center(
                child: Image.asset(
                  'assets/images/bottom_navigator/ic_sebha_sel.png',
                ),
              ),
            ),
            icon: Image.asset('assets/images/bottom_navigator/ic_sebha.png'),
            label: 'Sebha',
          ),
          BottomNavigationBarItem(
            activeIcon: Container(
              width: 60,
              height: 35,
              decoration: BoxDecoration(
                color: Colors.brown[500],
                borderRadius: BorderRadius.circular(20),
              ),
              child: Center(
                child: Image.asset(
                  'assets/images/bottom_navigator/ic_radio_sel.png',
                ),
              ),
            ),
            icon: Image.asset('assets/images/bottom_navigator/ic_radio.png'),
            label: 'Radio',
          ),
          BottomNavigationBarItem(
            activeIcon: Container(
              width: 60,
              height: 35,
              decoration: BoxDecoration(
                color: Colors.brown[500],
                borderRadius: BorderRadius.circular(20),
              ),
              child: Center(
                child: Image.asset(
                  'assets/images/bottom_navigator/ic_time_sel.png',
                ),
              ),
            ),
            icon: Image.asset('assets/images/bottom_navigator/ic_time.png'),
            label: 'Time',
          ),
        ],
      ),
    );
  }
}
