import 'package:flutter/material.dart';
import 'package:login/constanst.dart';

void main() => runApp(const FududeeyeApp());

class FududeeyeApp extends StatelessWidget {
  const FududeeyeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: const Color(0xFF1B0935),
        elevation: 0,
        automaticallyImplyLeading: false, // No back button
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // Logo
            Padding(
              padding: const EdgeInsets.only(top: 40.0),
              child: Image.asset(
                'images/logo.png',
                // height: 50,
                width: 50,
                fit: BoxFit.contain,
              ),
            ),

            // Center title
            RichText(
              text: const TextSpan(
                style: TextStyle(fontSize: 36, fontWeight: FontWeight.bold),
                children: [
                  TextSpan(
                    text: 'FUDU',
                    style: TextStyle(color: Colors.white),
                  ),
                  TextSpan(
                    text: 'DEEYE',
                    style: TextStyle(color: Color(0xFF00B8B0)),
                  ),
                ],
              ),
            ),

            // Notification icon
            IconButton(
              onPressed: () {},
              icon: const Icon(Icons.logout, color: Color(0xFF00B8B0)),
            ),
          ],
        ),
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.only(top: 0, bottom: 20, left: 0, right: 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Hero Section
              ClipRRect(
                // borderRadius: BorderRadius.circular(12),
                child: Stack(
                  children: [
                    Container(
                      height: 300,
                      width: MediaQuery.of(context).size.width / 0.5,
                      decoration: BoxDecoration(
                        image: DecorationImage(
                          image: AssetImage('images/home.png'),
                          // Replace with actual image
                          fit: BoxFit.cover,
                          colorFilter: ColorFilter.mode(
                            Colors.black.withOpacity(0.4),
                            BlendMode.darken,
                          ),
                        ),
                      ),
                    ),

                    Positioned(
                      // left: 16,
                      // top: 16,
                      child: Center(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(top: 60),
                              child: const Text(
                                "Find the right freelancer\nand client for you\nChoose Fududeeye",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 30,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            const SizedBox(height: 10),
                            ElevatedButton(
                              onPressed: () {},
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.orange,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(20),
                                ),
                              ),
                              child: const Text("Book Now"),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              // Search Bar
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10.0),
                child: Row(
                  children: [
                    Expanded(
                      child: TextField(
                        decoration: InputDecoration(
                          hintText: "Raadi xirfadle ama shaqaale",
                          filled: true,
                          fillColor: Colors.grey.shade200,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(30),
                            borderSide: BorderSide.none,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.teal,
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),
                      child: const Text(
                        "Search",
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 34),

              Padding(
                padding: const EdgeInsets.only(left: 20.0),
                child: const Text(
                  "CATEGORIES",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                    color: Color(0xFF1B0935),
                  ),
                ),
              ),

              const SizedBox(height: 10),

              Padding(
                padding: const EdgeInsets.only(right: 10, left: 10),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: custom(
                            Onpress: () {},
                            title: 'Electricity',
                            icon: Icons.flash_on,
                          ),
                        ),
                        Expanded(
                          child: custom(
                            Onpress: () {},
                            title: 'Welder',
                            icon: Icons.build,
                          ),
                        ),
                        Expanded(
                          child: custom(
                            Onpress: () {},
                            title: 'Plumber',
                            icon: Icons.handyman,
                          ),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        Expanded(
                          child: custom(
                            Onpress: () {},
                            title: 'Handyman',
                            icon: Icons.engineering,
                          ),
                        ),
                        Expanded(
                          child: custom(
                            Onpress: () {},
                            title: 'Content Creators',
                            icon: Icons.video_call,
                          ),
                        ),
                        Expanded(
                          child: custom(
                            Onpress: () {},
                            title: 'Computer Support',
                            icon: Icons.computer,
                          ),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        Expanded(
                          child: custom(
                            Onpress: () {},
                            title: 'Home Teaching',
                            icon: Icons.menu_book,
                          ),
                        ),
                        Expanded(
                          child: custom(
                            Onpress: () {},
                            title: 'Maids',
                            icon: Icons.person_outline,
                          ),
                        ),
                        Expanded(
                          child: custom(
                            Onpress: () {},
                            title: 'Carpenter',
                            icon: Icons.chair_alt,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              SizedBox(height: 24),

              //Most Popular Categories
              Padding(
                padding: const EdgeInsets.only(left: 20.0),
                child: const Text(
                  "Most Popular Categories",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),

              const SizedBox(height: 12),

              Container(
                height: 150,

                width: double.infinity,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: categories.length,
                  itemBuilder: (context, index) {
                    final category = categories[index];
                    return Row(
                      children: [
                        custom2(
                          imagePath: category.imagePath,
                          title: category.title,
                        ),
                      ],
                    );
                  },
                ),
              ),

              const SizedBox(height: 10),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.teal.shade300,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Expanded(
                        child: Text(
                          "Do you have a skill?\nJoin as a freelancer today!",
                          style: TextStyle(color: Colors.white, fontSize: 16),
                        ),
                      ),
                      ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: Colors.teal,
                        ),
                        child: const Text("Register"),
                      ),
                    ],
                  ),
                ),
              ),

              // const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}
