import 'package:flutter/material.dart';
import 'Contect.dart';
import 'Home_page.dart';

class AboutPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("About")),
      drawer: AppDrawer(),
      body: Center(
        child: Container(
          width: 300,
          height: 400,
          padding: EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Color(0xFF4E8098),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "Welcome to the About Page!",
                style: TextStyle(
                    fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 20),
              ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.white),
                onPressed: () {
                  Navigator.push(
                      context, MaterialPageRoute(builder: (_) => ContactPage()));
                },
                child: Text("Go to Contact Page",
                    style: TextStyle(color: Color(0xFF4E8098))),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
