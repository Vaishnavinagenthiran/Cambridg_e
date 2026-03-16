import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  final List<String> departments = const [
    "Civil Engineering",
    "Mechanical Engineering",
    "Electronics and Communication Engineering",
    "Computer Science and Engineering",
    "Information Technology",
    "Artificial Intelligence and Machine Learning",
  ];

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text("CamBridge Portal"),
        centerTitle: true,
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [

            const Text(
              "Departments",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            SizedBox(
              height: 40,

              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: departments.length,

                itemBuilder: (context, index) {

                  return Container(
                    margin: const EdgeInsets.only(right: 10),
                    padding: const EdgeInsets.symmetric(horizontal: 15),

                    decoration: BoxDecoration(
                      color: Colors.blue,
                      borderRadius: BorderRadius.circular(20),
                    ),

                    child: Center(
                      child: Text(
                        departments[index],
                        style: const TextStyle(
                          color: Colors.white,
                        ),
                      ),
                    ),
                  );

                },
              ),
            ),

            const SizedBox(height: 25),

            const Text(
              "Upcoming Events",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            Expanded(
              child: ListView(

                children: [

                  Card(
                    elevation: 3,
                    child: ListTile(
                      leading: const Icon(Icons.event),
                      title: const Text("AI Workshop"),
                      subtitle: const Text("CSE Department • March 25"),
                      trailing: ElevatedButton(
                        onPressed: () {},
                        child: const Text("Register"),
                      ),
                    ),
                  ),

                  Card(
                    elevation: 3,
                    child: ListTile(
                      leading: const Icon(Icons.event),
                      title: const Text("Robotics Seminar"),
                      subtitle: const Text("Mechatronics • April 2"),
                      trailing: ElevatedButton(
                        onPressed: () {},
                        child: const Text("Register"),
                      ),
                    ),
                  ),

                ],
              ),
            )

          ],
        ),
      ),
    );
  }
}