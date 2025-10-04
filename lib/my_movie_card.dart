import 'package:flutter/material.dart';

class MyMovieCard extends StatelessWidget {
  String imgUrl;
  bool isRecentlyAdded;
  bool isTopTen;
  bool isNetflixOriginals;

  MyMovieCard({
    required this.imgUrl,
    this.isRecentlyAdded = false,
    this.isTopTen = false,
    this.isNetflixOriginals = false,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 10,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(11)),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(11),
          image: DecorationImage(image: AssetImage(imgUrl), fit: BoxFit.cover),
        ),
        child: Stack(
          children: [
            isNetflixOriginals
                ? Image.asset(
                    "assets/images/ic_logo_n.png",
                    width: 40,
                    height: 40,
                  )
                : Container(),

            isTopTen
                ? Align(
                    alignment: Alignment.topRight,
                    child: Container(
                      width: 30,
                      height: 38,
                      decoration: BoxDecoration(
                        color: Colors.red,
                        borderRadius: BorderRadius.only(
                          topRight: Radius.circular(11),
                        ),
                      ),
                      child: Center(
                        child: RichText(
                          textAlign: TextAlign.center,
                          text: TextSpan(
                            text: "TOP",
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 10,
                            ),
                            children: [
                              TextSpan(
                                text: "\n10",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 19,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  )
                : Container(),

            isRecentlyAdded ? Align(
              alignment: Alignment(0, 1),
              child: Container(
                width: 110,
                height: 25,
                margin: EdgeInsets.symmetric(horizontal: 5),
                padding: EdgeInsets.symmetric(horizontal: 5, vertical: 5),
                decoration: BoxDecoration(
                  color: Colors.red,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(5))
                ),
                child: Center(
                  child: Text('Recently added', style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    fontSize: 11
                  ),),
                ),
              ),
            ) : Container(),
          ],
        ),
      ),
    );
  }
}
