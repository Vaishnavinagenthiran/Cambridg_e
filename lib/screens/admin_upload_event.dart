import 'package:flutter/material.dart';

class AdminUploadEvent extends StatefulWidget {
  const AdminUploadEvent({super.key});

  @override
  State<AdminUploadEvent> createState() => _AdminUploadEventState();
}

class _AdminUploadEventState extends State<AdminUploadEvent> {

  final titleController = TextEditingController();
  final venueController = TextEditingController();
  final dateController = TextEditingController();
  final timeController = TextEditingController();
  final linkController = TextEditingController();
  final descriptionController = TextEditingController();

  void publishEvent() {

    String title = titleController.text;
    String venue = venueController.text;
    String date = dateController.text;
    String time = timeController.text;
    String link = linkController.text;

    print(title);
    print(venue);
    print(date);
    print(time);
    print(link);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Event Published"))
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text("Upload Event"),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(

          children: [

            TextField(
              controller: titleController,
              decoration: const InputDecoration(
                labelText: "Event Title",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height:15),

            TextField(
              controller: venueController,
              decoration: const InputDecoration(
                labelText: "Venue",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height:15),

            TextField(
              controller: dateController,
              decoration: const InputDecoration(
                labelText: "Date",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height:15),

            TextField(
              controller: timeController,
              decoration: const InputDecoration(
                labelText: "Time",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height:15),

            TextField(
              controller: linkController,
              decoration: const InputDecoration(
                labelText: "Registration Link",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height:15),

            TextField(
              controller: descriptionController,
              maxLines: 3,
              decoration: const InputDecoration(
                labelText: "Description",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height:25),

            SizedBox(
              width: double.infinity,
              height: 50,

              child: ElevatedButton(
                onPressed: publishEvent,
                child: const Text("Publish Event"),
              ),
            )

          ],
        ),
      ),
    );
  }
}