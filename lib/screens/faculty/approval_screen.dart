import 'package:flutter/material.dart';

class ApprovalScreen extends StatefulWidget {
  final String dept;
  const ApprovalScreen({super.key, required this.dept});

  @override
  State<ApprovalScreen> createState() => _ApprovalScreenState();
}

class _ApprovalScreenState extends State<ApprovalScreen> {
  // Mock list of pending events for testing the UI
  List<Map<String, String>> pendingEvents = [
    {
      "title": "State Level Hackathon",
      "coordinator": "Rahul (CSE)",
      "date": "25 May 2026",
    },
    {
      "title": "AI Workshop",
      "coordinator": "Priya (CSE)",
      "date": "12 June 2026",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: Text("${widget.dept} Approvals"),
        centerTitle: true,
      ),
      body: pendingEvents.isEmpty
          ? const Center(child: Text("No pending requests!"))
          : ListView.builder(
              padding: const EdgeInsets.all(15),
              itemCount: pendingEvents.length,
              itemBuilder: (context, index) {
                final event = pendingEvents[index];
                return Card(
                  margin: EdgeInsets.only(bottom: 15),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                  elevation: 3,
                  child: Padding(
                    padding: const EdgeInsets.all(15.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(event['title']!, 
                          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 5),
                        Text("Requested by: ${event['coordinator']}", 
                          style: const TextStyle(color: Colors.blueGrey)),
                        const Divider(height: 25),
                        Row(
                          children: [
                            Expanded(
                              child: OutlinedButton.icon(
                                onPressed: () {
                                  setState(() => pendingEvents.removeAt(index));
                                },
                                icon: const Icon(Icons.close, color: Colors.red),
                                label: const Text("Reject", style: TextStyle(color: Colors.red)),
                                style: OutlinedButton.styleFrom(side: const BorderSide(color: Colors.red)),
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: ElevatedButton.icon(
                                onPressed: () {
                                  setState(() => pendingEvents.removeAt(index));
                                },
                                icon: const Icon(Icons.check, color: Colors.white),
                                label: const Text("Approve"),
                                style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
                              ),
                            ),
                          ],
                        )
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}