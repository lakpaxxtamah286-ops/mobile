import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,

      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Padding(
              padding: const EdgeInsets.only(
                left: 18,
                right: 18,
                top: 45,
              ),

              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,

                children: [

                  Text(
                    "Recently played",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 23,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  Row(
                    children: [

                      Icon(
                        Icons.notifications_none,
                        color: Colors.white,
                        size: 25,
                      ),

                      SizedBox(width: 18),

                      Icon(
                        Icons.history,
                        color: Colors.white,
                        size: 25,
                      ),

                      SizedBox(width: 18),

                      Icon(
                        Icons.settings,
                        color: Colors.white,
                        size: 25,
                      ),

                    ],
                  ),
                ],
              ),
            ),

            SizedBox(height: 25),


            Row(
              mainAxisAlignment: MainAxisAlignment.start,

              children: [

                SizedBox(width: 20),

                Column(
                  children: [

                    ClipRRect(
                      borderRadius: BorderRadius.circular(100),

                      child: Image.asset(
                        "assets/images/trishana.jpg",
                        height: 100,
                        width: 100,
                        fit: BoxFit.cover,
                      ),
                    ),

                    SizedBox(height: 8),

                    Text(
                      "Trishna Gurung",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),

                SizedBox(width: 25),

                Column(
                  children: [

                    ClipRRect(
                      borderRadius: BorderRadius.circular(100),

                      child: Image.asset(
                        "assets/images/bipul.jpeg",
                        height: 100,
                        width: 100,
                        fit: BoxFit.cover,
                      ),
                    ),

                    SizedBox(height: 8),

                    Text(
                      "Bipul Chettri",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ],
            ),

            SizedBox(height: 30),


            Row(
              children: [

                SizedBox(width: 18),

                Image.asset(
                  "assets/images/cd.jpg",
                  height: 75,
                  width: 75,
                  fit: BoxFit.cover,
                ),

                SizedBox(width: 10),

                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [

                    Text(
                      "#SPOTIFYWRAPPED",
                      style: TextStyle(
                        color: Colors.grey,
                        fontSize: 12,
                      ),
                    ),

                    Text(
                      "Your 2026 in review",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ],
            ),

            SizedBox(height: 22),


            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,

              children: [

                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [

                    Image.asset(
                      "assets/images/cd.jpg",
                      height: 190,
                      width: 190,
                      fit: BoxFit.cover,
                    ),

                    SizedBox(height: 8),

                    Text(
                      "Your Top Songs 2026",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),

                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [

                    Image.asset(
                      "assets/images/cd2.jpg",
                      height: 190,
                      width: 190,
                      fit: BoxFit.cover,
                    ),

                    SizedBox(height: 8),

                    Text(
                      "Your Artists Revealed",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ],
            ),

            SizedBox(height: 35),


            Padding(
              padding: const EdgeInsets.only(left: 18),

              child: Text(
                "Editor's picks",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            SizedBox(height: 20),


            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,

              children: [

                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [

                    Image.asset(
                      "assets/images/justine.jpg",
                      height: 190,
                      width: 190,
                      fit: BoxFit.cover,
                    ),

                    SizedBox(height: 8),

                    Text(
                      "Justine Biber, Flatline,",
                      style: TextStyle(
                        color: Colors.grey,
                        fontSize: 13,
                      ),
                    ),

                    Text(
                      "Juice WRLD, Post Malone",
                      style: TextStyle(
                        color: Colors.grey,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),

                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [

                    Image.asset(
                      "assets/images/yabesh.jpg",
                      height: 190,
                      width: 190,
                      fit: BoxFit.cover,
                    ),

                    SizedBox(height: 8),

                    Text(
                      "Pokhara, Dada Pari",
                      style: TextStyle(
                        color: Colors.grey,
                        fontSize: 13,
                      ),
                    ),

                    Text(
                      "Glass Animals, Charli XCX",
                      style: TextStyle(
                        color: Colors.grey,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ],
            ),

            SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}