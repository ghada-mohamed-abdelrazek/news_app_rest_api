import 'package:flutter/material.dart';
import 'package:new_app_iti/core/resource/app_img.dart';

import '../../model/article_model.dart';
import '../home_Screen/home_screen.dart';

class Detail extends StatelessWidget {
  const Detail({super.key, required this.model});
  final ArticleModel model;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,

        leading: Padding(
          padding: const EdgeInsets.only(left: 20),
          child: GestureDetector(
            onTap: (){
              Navigator.of(context).push(
                  MaterialPageRoute(builder: (context){
                    return HomeScreen();
                  }
                  ));
            },
            child: Icon(Icons.arrow_back_ios,
                color: Colors.black),
          ),
        ),
        centerTitle: true,
        title: Text(
          "News Detail",
          style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: Colors.black
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 20),
            child: Icon(Icons.bookmark_border),
          )
        ],
      ),

        body:Padding(

        padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 372,
                height: 194,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                    child: Image.network(model.urlToImage??"",
                        fit: BoxFit.cover),
                ),
              ),
            ),
            SizedBox(height: 10,),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 40),
              child: Row(
                children: [
                  Text(model.author??"",
                  style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: Colors.black
                  ),
                  ),
                  Spacer(),
                  Icon(Icons.favorite_border_outlined,
                  color: Colors.black),
                  Text("204",
                    style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: Colors.black
                    ),
                  )
                ],
              ),
            ),
            SizedBox(height: 4,),
            Text("8 min read . Updated: ${model.publishedAt??""}" ,
              style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: Colors.black
              ),
            ),
            SizedBox(height: 10,),
            Container(
              width: 400,
              height: 72,
              child: Text(model.title??"",
                style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.black
                ),
              ),
            ),
            SizedBox(height: 30,),
            Container(
              width: 400,

              child: Text(model.description??"",
                style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w500,
                    color: Color(0xff322933)
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
