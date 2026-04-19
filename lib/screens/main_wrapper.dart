import 'package:flutter/material.dart';
// Imports based on your sidebar structure
import 'login_screen.dart'; 
import 'student/student_home.dart';
import 'coordinator/upload_event_screen.dart';
import 'faculty/approval_screen.dart';

class MainWrapper extends StatefulWidget {
  final String userRole;
  final String userDept;

  const MainWrapper({
    super.key,
    required this.userRole,
    required this.userDept,
  });

  @override
  State<MainWrapper> createState() => _MainWrapperState();
}

class _MainWrapperState extends State<MainWrapper> {
  int _selectedIndex = 0;

  // This function returns the correct screen based on Role and selected Tab
  Widget _getSelectedScreen() {
    if (widget.userRole == 'coordinator') {
      return _coordinatorPages()[_selectedIndex];
    } else if (widget.userRole == 'faculty') {
      return _facultyPages()[_selectedIndex];
    } else {
      return _studentPages()[_selectedIndex];
    }
  }

  // --- Student Screen List ---
  List<Widget> _studentPages() => [
    StudentHomeScreen(dept: widget.userDept),
    const Center(child: Text("My Registrations", style: TextStyle(fontSize: 20))),
    const Center(child: Text("Profile Settings", style: TextStyle(fontSize: 20))),
  ];

  // --- Coordinator Screen List ---
  List<Widget> _coordinatorPages() => [
    const Center(child: Text("Coordinator Dashboard", style: TextStyle(fontSize: 20))),
    UploadEventScreen(dept: widget.userDept),
    const Center(child: Text("Profile Settings", style: TextStyle(fontSize: 20))),
  ];

  // --- Faculty Screen List ---
  List<Widget> _facultyPages() => [
    const Center(child: Text("Recent Events Feed", style: TextStyle(fontSize: 20))),
    ApprovalScreen(dept: widget.userDept),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.userDept),
        backgroundColor: const Color(0xFF003366), // KEC Deep Blue
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout_rounded, color: Colors.white),
            onPressed: () {
              // Instant Exit: No dialog, straight to login
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (context) => LoginScreen()), 
                (route) => false,
              );
            },
          ),
        ],
      ),
      body: _getSelectedScreen(),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        selectedItemColor: const Color(0xFF003366),
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        items: _buildNavItems(),
      ),
    );
  }

  List<BottomNavigationBarItem> _buildNavItems() {
    if (widget.userRole == 'coordinator') {
      return const [
        BottomNavigationBarItem(icon: Icon(Icons.dashboard), label: "Home"),
        BottomNavigationBarItem(icon: Icon(Icons.add_box), label: "Upload"),
        BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
      ];
    } else if (widget.userRole == 'faculty') {
      return const [
        BottomNavigationBarItem(icon: Icon(Icons.rss_feed), label: "Feed"),
        BottomNavigationBarItem(icon: Icon(Icons.rule), label: "Approvals"),
      ];
    } else {
      return const [
        BottomNavigationBarItem(icon: Icon(Icons.home), label: "Events"),
        BottomNavigationBarItem(icon: Icon(Icons.event_available), label: "Registered"),
        BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
      ];
    }
  }
}