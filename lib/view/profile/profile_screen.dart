import 'package:flutter/material.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:  Text("lil.starrrrrrrrree"),
        leading:  Icon(Icons.arrow_back_ios_new),
        actions:  [
          Icon(Icons.more_horiz),
        ],
        centerTitle: true,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              crossAxisAlignment: CrossAxisAlignment.center,
            children: [

              ClipRRect(
                borderRadius: BorderRadius.circular(100),
                child: Image.asset("assets/images/instaprof.png",
                height: 100,
                width: 100, fit: BoxFit.cover,
                ),
              ),
              Column(
                children: [
                  Text("174"),
                  Text("Posts"),
                ],
              ),

              Column(
                children: [
                  Text("700k"),
                  Text("Followers"),
                ],
              ),

              Column(
                children: [
                  Text("116"),
                  Text("Following"),
                ],
              ),
              // Image.asset("assets/images/lo
            ],
          ),
          SizedBox(height: 15),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Lakpa Tamang", style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),),
              SizedBox(height: 5),
              Text("Lakpa Tamang is the student of Softwarica College",style: TextStyle(
                color: Colors.lightBlue,
              ),),
              SizedBox(height: 3),
              Text("DM for collabaration",style: TextStyle(
                color: Colors.lightBlue,
              ),),
            ],
          ),
          SizedBox(height: 5),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Column(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(100),
                    child: Image.asset( "assets/images/c1.jpg",
                      height: 70,
                      width: 70,
                      fit: BoxFit.cover,
                    ),
                  ),
                  SizedBox(height: 5),
                  Text("Cat"),
                ],
              ),
            Column(
              children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(100),
                child: Image.asset("assets/images/cat.jpg",
                  height: 70,
                  width: 70,
                  fit: BoxFit.cover,
                ),
              ),
               SizedBox(height: 5),
               Text("Black")
            ],
            ),


              Column(
                children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(100),
                child: Image.asset("assets/images/snake.jpg",
                  height: 70,
                  width: 70,
                  fit: BoxFit.cover,
                ),
              ),
                  SizedBox(height: 5),
              Text("Snake")
                  ],
              ),

              Column(
                children: [

              ClipRRect(
                borderRadius: BorderRadius.circular(100),
                child: Image.asset("assets/images/tiger.jpg",
                  height: 70,
                  width: 70,
                  fit: BoxFit.cover,
                ),
              ),
                  SizedBox(height: 5),
                  Text("Tiger")
                  ],
              ),
            ],
          )
        ],
      ),
    );
  }
}