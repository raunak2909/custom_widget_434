import 'package:custom_widget_434/my_movie_card.dart';
import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  final List<Map<String, dynamic>> movies = [
    {
      "imgUrl": "assets/images/bg_movie_1.png",
      "isRecentlyAdded": true,
      "isNetflixOriginals": true,
      "isTopTen": false,
    },
    {
      "imgUrl": "assets/images/bg_movie_2.png",
      "isRecentlyAdded": false,
      "isNetflixOriginals": false,
      "isTopTen": false,
    },
    {
      "imgUrl": "assets/images/bg_movie_3.png",
      "isRecentlyAdded": false,
      "isNetflixOriginals": false,
      "isTopTen": true,
    },
    {
      "imgUrl": "assets/images/bg_movie_2.png",
      "isRecentlyAdded": true,
      "isNetflixOriginals": true,
      "isTopTen": false,
    },
    {
      "imgUrl": "assets/images/bg_movie_3.png",
      "isRecentlyAdded": false,
      "isNetflixOriginals": false,
      "isTopTen": false,
    },
    {
      "imgUrl": "assets/images/bg_movie_1.png",
      "isRecentlyAdded": true,
      "isNetflixOriginals": true,
      "isTopTen": false,
    },
    {
      "imgUrl": "assets/images/bg_movie_2.png",
      "isRecentlyAdded": false,
      "isNetflixOriginals": true,
      "isTopTen": false,
    },
    {
      "imgUrl": "assets/images/bg_movie_3.png",
      "isRecentlyAdded": false,
      "isNetflixOriginals": false,
      "isTopTen": true,
    },
    {
      "imgUrl": "assets/images/bg_movie_2.png",
      "isRecentlyAdded": true,
      "isNetflixOriginals": true,
      "isTopTen": false,
    },
    {
      "imgUrl": "assets/images/bg_movie_3.png",
      "isRecentlyAdded": false,
      "isNetflixOriginals": false,
      "isTopTen": false,
    },
    // Add more movies as needed
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset("assets/images/ic_logo_n.png", width: 40, height: 40,),
            Text('Netflix'),
          ],
        ),
      ),
      body: GridView.builder(
        gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
          maxCrossAxisExtent: 200,
          mainAxisSpacing: 3,
          crossAxisSpacing: 3,
          childAspectRatio: 7/10
        ),
        itemCount: movies.length,
        itemBuilder: (_, index){
          return MyMovieCard(
            imgUrl: movies[index]["imgUrl"],
            isTopTen: movies[index]["isTopTen"],
            isNetflixOriginals: movies[index]["isNetflixOriginals"],
            isRecentlyAdded: movies[index]["isRecentlyAdded"],
          );
        },
      ),
    );
  }
}
