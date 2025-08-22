import 'package:flutter/material.dart';

void main() {
  runApp(const CourseDashboardApp());
}

class CourseDashboardApp extends StatelessWidget {
  const CourseDashboardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Course Dashboard App',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const DashboardScreen(),
    );
  }
}

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _selectedIndex = 0;
  double _buttonSize = 60; // for animated button
  String _selectedCategory = "Science"; // for dropdown

  // Sample course data
  final List<Map<String, String>> courses = [
    {"name": "Flutter Development", "instructor": "Dr. Collins"},
    {"name": "Data Structures", "instructor": "Prof. James"},
    {"name": "Cloud Computing", "instructor": "Dr. Smith"},
    {"name": "Cyber Security", "instructor": "Prof. Alice"},
    {"name": "Artificial Intelligence", "instructor": "Dr. Taylor"},
  ];

  // Bottom Navigation Pages
  final List<String> pages = ["Home", "Courses", "Profile"];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  void _showLogoutDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Logout"),
        content: const Text("Are you sure you want to exit the app?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context), // Cancel
            child: const Text("No"),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true), // Exit
            child: const Text("Yes"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Course Dashboard - ${pages[_selectedIndex]}"),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: _showLogoutDialog,
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Dropdown for categories
            DropdownButton<String>(
              value: _selectedCategory,
              items: ["Science", "Arts", "Technology"].map((String category) {
                return DropdownMenuItem(value: category, child: Text(category));
              }).toList(),
              onChanged: (newValue) {
                setState(() {
                  _selectedCategory = newValue!;
                });
              },
            ),
            Text(
              "Selected Category: $_selectedCategory",
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 20),

            // Course List View (only show on Courses tab)
            if (_selectedIndex == 1)
              Expanded(
                child: ListView.builder(
                  itemCount: courses.length,
                  itemBuilder: (context, index) {
                    return ListTile(
                      leading: const Icon(Icons.book, color: Colors.blue),
                      title: Text(courses[index]["name"]!),
                      subtitle: Text(
                        "Instructor: ${courses[index]["instructor"]}",
                      ),
                    );
                  },
                ),
              ),

            // Show active tab
            if (_selectedIndex != 1)
              Expanded(
                child: Center(
                  child: Text(
                    "You are on the ${pages[_selectedIndex]} tab",
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),

            const SizedBox(height: 20),

            // Animated Enroll Button
            AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              width: _buttonSize,
              height: _buttonSize,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  shape: const CircleBorder(),
                  padding: const EdgeInsets.all(20),
                ),
                onPressed: () {
                  setState(() {
                    _buttonSize = _buttonSize == 60 ? 80 : 60; // toggle size
                  });
                },
                child: const Icon(Icons.add, size: 30),
              ),
            ),
          ],
        ),
      ),

      // Bottom Navigation
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.book), label: "Courses"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
    );
  }
}
