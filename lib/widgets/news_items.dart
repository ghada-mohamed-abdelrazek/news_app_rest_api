import 'package:flutter/material.dart';

class NewsItems extends StatelessWidget {
  NewsItems({super.key, required this.newsImg, required this.newsDate, required this.newsText, required this.author, });
  final String newsImg;
  final String newsText;
  final String author;
  final String newsDate;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Row(
        children:[

          Image.network("$newsImg",
            width: 150,
            height: 110,),
          SizedBox(width:16 ),
          Expanded(
            flex: 4,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(author,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600
                  ),
                ),
                SizedBox(height: 2,),
                Text(newsText,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600
                  ),
                ),
                Row(
                  children: [
                    SizedBox( width:70),
                    Text(newsDate,
                      style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w600,
                          color: Color(0xffD2B0B0)
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
