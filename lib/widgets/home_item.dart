
import 'package:flutter/material.dart';

import '../features/result_screens/result_view.dart';

class HomeItem  extends StatelessWidget {
   HomeItem ({super.key, required this.searchTitle});
   List<String> searchTitles = ["travel", "technology", "business", "entertainment"];

   final String searchTitle;
  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed:() {

        Navigator.of(context).push(
            MaterialPageRoute(
                builder: (context) => ResultScreen(query: searchTitles[0])
            )
        );
      },
      icon: Container(
        width:140,
        height: 39,
        decoration:BoxDecoration(
          color: Colors.white,
          border:Border.all(color: Colors.black),
          borderRadius: BorderRadius.circular(32),
        ),
        child: Center(
          child: Text(searchTitle,
              style:TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                  color: Colors.black
              )
          ),
        ),
      ),
    );
  }
}
