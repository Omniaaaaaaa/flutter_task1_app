import 'package:flutter/material.dart';
import 'About.dart';
import 'Contect.dart';

class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Home Page")),
      drawer: AppDrawer(),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "Welcome to the Home Page!",
                style: TextStyle(
                    fontSize: 22, fontWeight: FontWeight.bold, color: Colors.black87),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 20),
              Text(
                "Click below to learn more about us.",
                style: TextStyle(color: Colors.grey[700]),
              ),
              SizedBox(height: 30),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(context,
                      MaterialPageRoute(builder: (context) => AboutPage()));
                },
                child: Text("Go to About Page"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Drawer widget reusable in all pages
class AppDrawer extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: Color(0xFFF5F7FA),
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: BoxDecoration(color: Color(0xFF4E8098)),
            child: Center(
              child: Text(
                "Navigation Menu",
                style: TextStyle(color: Colors.white, fontSize: 22),
              ),
            ),
          ),
          ListTile(
            leading: Icon(Icons.home, color: Color(0xFF4E8098)),
            title: Text('Home'),
            onTap: () {
              Navigator.pushReplacement(
                  context, MaterialPageRoute(builder: (_) => HomePage()));
            },
          ),
          ListTile(
            leading: Icon(Icons.info, color: Color(0xFF4E8098)),
            title: Text('About'),
            onTap: () {
              Navigator.pushReplacement(
                  context, MaterialPageRoute(builder: (_) => AboutPage()));
            },
          ),
          ListTile(
            leading: Icon(Icons.contact_mail, color: Color(0xFF4E8098)),
            title: Text('Contact'),
            onTap: () {
              Navigator.pushReplacement(
                  context, MaterialPageRoute(builder: (_) => ContactPage()));
            },
          ),
        ],
      ),
    );
  }
}
