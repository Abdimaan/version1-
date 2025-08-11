import 'package:flutter/material.dart';
import 'package:login/constanst.dart';

void main() => runApp(const FududeeyeApp());

class FududeeyeApp extends StatelessWidget {
  const FududeeyeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: providerhome(),
    );
  }
}

class providerhome extends StatelessWidget {
  const providerhome({super.key});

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
                          image: AssetImage('images/provider.png'),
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
                                "welcome back\n Abdirahman",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 60,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
