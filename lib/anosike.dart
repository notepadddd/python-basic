import 'package:flutter/material.dart';

void main() {
  runApp(const Anosike());
}

class Anosike extends StatelessWidget {
  const Anosike({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 113, 94, 36),

      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 0, 255, 170),
        elevation: 0,
        centerTitle: true,
        title: const Text(
          "WELCOME",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        leading: const Icon(Icons.menu),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const Text(
              "Welcome Alex!",
              style: TextStyle(
                fontSize: 34,
                fontWeight: FontWeight.bold,
                color: Color.fromARGB(255, 0, 128, 255),
              ),
            ),

            const SizedBox(height: 5),

            const Text(
              "We're glad to have you back.",
              style: TextStyle(fontSize: 18, color: Color.fromARGB(137, 0, 55, 255)),
            ),

            const SizedBox(height: 25),

            // Profile Card
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color.fromARGB(38, 96, 1, 96),
                borderRadius: BorderRadius.circular(18),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.3),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                children: [
                  const Text(
                    "PROFILE DETAILS",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 24,
                      color: Color.fromARGB(255, 255, 0, 72),
                    ),
                  ),

                  const SizedBox(height: 20),

                  Row(
                    children: [
                      CircleAvatar(
                        radius: 45,
                        backgroundColor: const Color.fromARGB(255, 255, 170, 0),
                        child: const Icon(
                          Icons.person,
                          size: 60,
                          color: Color.fromARGB(143, 251, 0, 255),
                        ),
                      ),

                      const SizedBox(width: 25),

                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "MEMBER SINCE",
                              style: TextStyle(
                                fontSize: 16,
                                color: Color.fromARGB(255, 255, 0, 0),
                              ),
                            ),

                            Text(
                              "OCT 2023",
                              style: TextStyle(
                                fontSize: 28,
                                fontWeight: FontWeight.bold,
                                color: Color.fromARGB(255, 255, 0, 0),
                              ),
                            ),

                            SizedBox(height: 10),

                            Text(
                              "ACCOUNT STATUS",
                              style: TextStyle(
                                fontSize: 16,
                                color: Color.fromARGB(255, 255, 0, 0),
                              ),
                            ),

                            Text(
                              "ACTIVE",
                              style: TextStyle(
                                fontSize: 28,
                                fontWeight: FontWeight.bold,
                                color: Color.fromARGB(255, 255, 4, 4),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            // Reports Button
            SizedBox(
              width: double.infinity,
              height: 60,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xff1F5A46),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
                onPressed: () {},
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    SizedBox(),
                    Text(
                      "VIEW ALL REPORTS",
                      style: TextStyle(
                        fontSize: 20,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Icon(Icons.north_east, color: Colors.white),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 25),

            activityTile(
              Icons.star,
              Colors.amber,
              "Onboarding Completed",
              "5m ago",
            ),

            const SizedBox(height: 15),

            activityTile(
              Icons.check_circle,
              Colors.grey,
              "Profile Photo Updated",
              "20m ago",
            ),
          ],
        ),
      ),
    );
  }

  Widget activityTile(IconData icon, Color color, String title, String time) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.25),
            blurRadius: 6,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Icon(icon, color: color),

          const SizedBox(width: 15),

          Expanded(
            child: Text(
              title,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
          ),

          Text(time, style: const TextStyle(color: Colors.black54)),
        ],
      ),
    );
  }
}
