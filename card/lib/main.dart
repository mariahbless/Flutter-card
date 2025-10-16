import 'package:flutter/material.dart';

void main() {
  runApp(const ProfileCardApp());
}

class ProfileCardApp extends StatelessWidget {
  const ProfileCardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, // hides the debug banner
      home: const ProfilePage(),
    );
  }
}

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Profile Card'),
        backgroundColor: Colors.blueAccent,
        centerTitle: true,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.blueAccent, Colors.lightBlueAccent],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Center(
          child: SizedBox(
            width: 320, // 👈 sets card width (adjust as you like)
            child: Card(
              elevation: 12, // shadow effect
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Profile image
                    const Center(
                      child: CircleAvatar(
                        radius: 60,
                        backgroundImage: AssetImage('assets/profile.jpg'),
                      ),
                    ),
                    const SizedBox(height: 30),

                    // Personal details
                    const Text(
                      'First Name: Mary', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                                        const Text('Last Name: Akello', style: TextStyle(fontSize: 18)),
                    const Text('Email: maryakello@gmail.com', style: TextStyle(fontSize: 18)),
                    const Text('Phone: +256 789 123456', style: TextStyle(fontSize: 18)),
                    const Text('Address: Bweyogerere, Kampala', style: TextStyle(fontSize: 18)),
                    const Text('Occupation: Student', style: TextStyle(fontSize: 18)),
                    const Text('Hobby: Coding and Reading', style: TextStyle(fontSize: 18)),

                    const SizedBox(height: 40),

                    
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
