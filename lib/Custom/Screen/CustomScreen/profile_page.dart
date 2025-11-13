import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Profile"),
          centerTitle: true,
          backgroundColor: Colors.deepPurple),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            CircleAvatar(radius: 50,
                backgroundColor: Colors.deepPurple,
                child: Icon(Icons.person, size: 60, color: Colors.white)),
            SizedBox(height: 16),
            Text("SHAWON", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            Text("ahshawon777@gmail.com", style: TextStyle(color: Colors.grey)),
            SizedBox(height: 30),
            Card(
              child: ListTile(
                leading: Icon(Icons.phone),
                title: Text("+880 188 765 6470"),
              ),
            ),
            Card(
              child: ListTile(
                leading: Icon(Icons.location_on),
                title: Text("Dhaka, Bangladesh"),
              ),
            ),
            Card(
              child: ListTile(
                leading: Icon(Icons.edit),
                title: Text("Edit Profile"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}