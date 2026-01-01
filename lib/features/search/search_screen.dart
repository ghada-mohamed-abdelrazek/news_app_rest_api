
import 'package:flutter/material.dart';
import 'package:new_app_iti/features/home_Screen/home_screen.dart';

import '../../widgets/results_items.dart';
import '../result_screens/result_view.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 20),
        child: Column(
          children: [
            SafeArea(
              child:
                  TextField(
                    decoration: InputDecoration(
                      filled: true,
                      suffix: GestureDetector(
                        onTap: (){
                          Navigator.of(context).push(
                              MaterialPageRoute(builder: (context){
                                return HomeScreen();
                              }
                              ));
                        },
                        child: Icon(Icons.cancel,
                          color:Color(0xffCCCCCC),),
                      ),
                      prefixIcon: Icon(Icons.search,
                          color:Color(0xff8A8184)),
                      fillColor: Color(0xffF0EFF0),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(color:Color(0xff577CD9) ),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      enabledBorder: OutlineInputBorder(
                          borderSide: BorderSide(color:Colors.transparent)
                      ),
                      errorBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.red.shade900)
                      ),
                      hintText: "Search",
                    ),
                    onSubmitted:(value) {
                      Navigator.of(context).push(
                          MaterialPageRoute(
                              builder: (context) => ResultScreen(query: value)
                          )
                      );
                    },
                  ),
            ),
          ],
        ),
      ),
    );
  }
}
