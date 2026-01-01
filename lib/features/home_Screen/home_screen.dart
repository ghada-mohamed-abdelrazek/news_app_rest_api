import 'package:flutter/material.dart';
import 'package:new_app_iti/core/resource/app_img.dart';
import 'package:new_app_iti/features/home_Screen/home_cuibit.dart';
import 'package:new_app_iti/features/home_Screen/home_state.dart';
import 'package:new_app_iti/features/search/search_screen.dart';
import 'package:new_app_iti/widgets/home_item.dart';
import 'package:new_app_iti/widgets/news_items.dart';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../detail/detail_screen.dart';

class HomeScreen extends StatelessWidget {
    HomeScreen({super.key});
   List<String> searchTitles = ["Travel", "Technology", "Business", "Entertainment"];
   @override
  Widget build(BuildContext context) {
     return BlocProvider(
         create: (context) => HomeCubit()..getHeadLineData(),
    child:Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading:Icon(Icons.menu,color: Colors.black),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 20),
            child: Row(
              children: [
                GestureDetector(
                    onTap: (){
                      Navigator.of(context).push(
                          MaterialPageRoute(builder: (context){
                            return SearchScreen();
                          }
                          ));
                    },
                    child: Icon(Icons.search,color: Colors.black)),
                SizedBox(width: 12,),
                Icon(Icons.notifications_rounded, color: Colors.black),
              ],
            ),
          ),

        ],
      ),
      body:
      BlocBuilder<HomeCubit,HomeState>(
        builder: (context,state) {
          print("=========================$state=============");

          if(state is HomeLoading){
            return Center(child: CircularProgressIndicator(
              valueColor:AlwaysStoppedAnimation<Color>(Color(0xff001F3F))
            ));
          }
          if(state is HomeFailure){
            return Center(child: Text(state.msg),);
          }
          if(state is HomeSuccess) {
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  Row(
                    children: [
                      Text("Breaking News",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Colors.black,
                        ),
                      ),
                      Spacer(),
                      GestureDetector(
                        onTap:(){
                          Navigator.of(context).push(
                            MaterialPageRoute(
                                builder:(context)=> Detail(
                                  model:state.model[0],
                                )
                            ),
                          );
                        },
                        child: Text("See More",
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: Color(0xff2C57F0),
                          ),
                        ),
                      ),
                    ],
                  ),
                  Container(
                    width: 460,
                    height: 200,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      child: Image.network(
                        state.model[0].urlToImage??
                            "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT3fGg33KuieCuoDec57yDDJCiFcNmSLMBSwg&s",
                        fit: BoxFit.cover,
                        width: 460,
                        height: 150,
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 60,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      physics: const ClampingScrollPhysics(),
                      itemCount: searchTitles.length,
                      itemBuilder: (context, index) {
                        return HomeItem(searchTitle: searchTitles[index],);
                      },
                    ),
                  ),
                  Row(
                    children: [
                      Text("News For You",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Colors.black,
                        ),
                      ),
                      Spacer(),
                      Text("See More",
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: Color(0xff2C57F0),
                        ),
                      ),
                    ],
                  ),
                  Expanded(
                    child: ListView.separated(
                        scrollDirection: Axis.vertical,
                        itemBuilder: (context, index) {
                          return GestureDetector(
                            onTap: (){
                              Navigator.of(context).push(
                                MaterialPageRoute(
                                    builder:(context)=> Detail(
                                      model:state.model[index+1],
                                    )
                                ),
                              );
                            },
                            child: NewsItems(
                              newsImg: state.model[index+1].urlToImage??"https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT3fGg33KuieCuoDec57yDDJCiFcNmSLMBSwg&s",
                              newsDate: state.model[index+1].publishedAt??"June 13,2024",
                              newsText:  state.model[index+1].description??"Chhattisgarh Polls: Ex Cong MLA Blames TS Deo For Losing Power",
                              author: state.model[index+1].author??"data",
                            ),
                          );
                        },
                        separatorBuilder:(context, index) =>  Divider(),
                        itemCount:state.model.length-1
                    ),
                  ),
                ],
              ),


            );
          }
          return SizedBox();
        }
      ),
    ),
     );
  }
}
