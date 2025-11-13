import 'package:flutter/material.dart';

class SettingPage extends StatelessWidget {
  const SettingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          title: Text("Settings"),
          centerTitle: true,
          backgroundColor: Colors.deepPurple),
      body: ListView(
        children: [
          ListTile(title: Text("Account"), trailing: Icon(Icons.account_circle_sharp,size: 30,)),
          ListTile(title: Text("Privacy Policy"), trailing: Icon(Icons.privacy_tip_outlined,size: 30,)),
          ListTile(title: Text("Language"), trailing: Icon(Icons.language,size: 30,)),
          ListTile(title: Text("Phone Number"), trailing: Icon(Icons.phone)),
          ListTile(title: Text("Logout"), trailing: Icon(Icons.exit_to_app,size: 30,color: Colors.red)),
        ],
      ),
    );
  }
}
