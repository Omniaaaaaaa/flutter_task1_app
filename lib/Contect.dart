import 'package:flutter/material.dart';
import 'Home_page.dart';

class ContactPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Contact")),
      drawer: AppDrawer(),
      body: Center(
        child: Container(
          width: 350,
          height: 400,
          padding: EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Color(0xFFE3EEF5),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(children: [
                Icon(Icons.phone, color: Color(0xFF4E8098)),
                SizedBox(width: 10),
                Text("Phone: +201005574810"),
              ]),
              SizedBox(height: 20),
              Row(children: [
                Icon(Icons.email, color: Color(0xFF4E8098)),
                SizedBox(width: 10),
                Text("Email: omniaaaayman@gmail.com"),
              ]),
              SizedBox(height: 20),
              Row(children: [
                Icon(Icons.facebook, color: Color(0xFF4E8098)),
                SizedBox(width: 10),
                Text("Facebook: @omniaayman"),
              ]),
            ],
          ),
        ),
      ),
    );
  }
}
