import 'package:flutter/material.dart';

import '../core/resource/app_img.dart';

class ResultsItems extends StatelessWidget {
   const ResultsItems({super.key, required this.text, required this.author, required this.date, required this.img});
 final String text;
 final String author;
 final String date;
 final String img;
  @override
  Widget build(BuildContext context) {
    return Container(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16,vertical: 20),
        child: Container(
          child: Row(
            children: [
              Container(
                width: 238,
                height: 80,
                child: Column(
                  children: [
                    Text(text,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 18,
                          color: Colors.black
                      ),
                    ),
                    Text(
                      "$author . $date",
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,

                      style: TextStyle(
                          fontWeight: FontWeight.w400,
                          fontSize: 12,
                          color: Color(0xff6D6265)
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(
                  width: 8
              ),
              Container(
                decoration:BoxDecoration(
                    borderRadius: BorderRadius.circular(30)
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: Image.network(img,
                    fit: BoxFit.cover,
                    width:112,
                    height: 80,
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
