import 'package:flutter/material.dart';
import 'package:curved_navigation_bar/curved_navigation_bar.dart';
class BottomNavBar extends StatefulWidget {
  @override
  _BottomNavBarState createState() => _BottomNavBarState();
}

class _BottomNavBarState extends State<BottomNavBar> {
  int _page = 0;
  GlobalKey<CurvedNavigationBarState> _bottomNavigationKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
        bottomNavigationBar: CurvedNavigationBar(
          key: _bottomNavigationKey,
          index: 0,
          items: <Widget>[
            Icon(Icons.home,color: Colors.white,size: 30),
            Icon(Icons.search,color: Colors.white, size: 30),
            Icon(Icons.bookmark_border,color: Colors.white, size: 30),

          ],
          color: Color(0xff001F3F),
          buttonBackgroundColor: Color(0xffFFA500),
          backgroundColor: Colors.white,
          animationCurve: Curves.easeInBack,
          animationDuration: Duration(milliseconds: 600),
          onTap: (index) {
            setState(() {
              _page = index;
            });
          },
          letIndexChange: (index) => true,
        ),



    );
  }
}