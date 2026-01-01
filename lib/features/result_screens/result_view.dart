import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:new_app_iti/core/resource/app_img.dart';
import 'package:new_app_iti/features/home_Screen/home_screen.dart';
import 'package:new_app_iti/features/search/search_screen.dart';
import 'package:new_app_iti/widgets/results_items.dart';

import '../detail/detail_screen.dart';
import '../home_Screen/home_cuibit.dart';
import '../home_Screen/home_state.dart';

class ResultScreen extends StatelessWidget {
   ResultScreen({super.key, this.query});
   final query;
   List<String> searchTitles = ["travel", "Technology", "Business", "Entertainment"];

   @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => HomeCubit()..searchEndPoints(query: query),
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.white,
      
          leading: GestureDetector(
            onTap: (){
              Navigator.of(context).push(
                  MaterialPageRoute(builder: (context){
                    return HomeScreen();
                  }
                  ));
            },
            child: Icon(Icons.arrow_back,
                color: Colors.black),
          ),
          centerTitle: true,
          title: Text(
            "Search results",
            style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: Colors.black
            ),
          ),
        ),
        body: BlocBuilder<HomeCubit,HomeState>(
          builder: (context,state) {
            print("=========================$state=============");

            if (state is HomeLoading) {
              return Center(child: CircularProgressIndicator(

                  valueColor:AlwaysStoppedAnimation<Color>(Color(0xff001F3F))

              ));
            }
            if (state is HomeFailure) {
              return Center(child: Text(state.msg),);
            }
            if (state is HomeSuccess) {
              return ListView.separated(
                  itemBuilder: (context, index) {
                    return GestureDetector(
                      onTap: (){
                        Navigator.of(context).push(
                          MaterialPageRoute(
                              builder:(context)=> Detail(
                                model:state.model[index],
                              )
                          ),
                        );
                      },
                      child: ResultsItems(
                        text: state.model[index].title ?? "",
                        author: state.model[index].author ?? "",
                        date: state.model[index].publishedAt ?? "",
                        img: state.model[index].urlToImage ?? "",
                      ),
                    );
                  },
                  separatorBuilder: (context, index) => Divider(),
                  itemCount: state.model.length
              );
            }
            return SizedBox();
          }
        ),
      ),
    );
  }
}
