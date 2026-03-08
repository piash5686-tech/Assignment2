import 'package:flutter/material.dart';

class WadeWarren extends StatelessWidget {
  const WadeWarren({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Profile',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w500,
                  color: Colors.black54,
                ),
              ),
              SizedBox(height: 22),
              Center(
                child: Stack(
                  children: [
                    CircleAvatar(
                      radius: 60,
                      backgroundImage: AssetImage(
                        'assets/images/Ellipse 1200.png',
                      ),
                    ),
                    Positioned(
                      bottom: 0,
                      right: 0,
                      child: CircleAvatar(
                        backgroundColor: Color(0xFF1B6EF7),
                        child: Icon(Icons.photo_filter, color: Colors.white),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 6),
              Center(
                child: Text(
                  'Wade Warren',
                  style: TextStyle(
                    fontWeight: FontWeight.w500,
                    fontSize: 18,
                    color: Colors.black,
                  ),
                ),
              ),
              SizedBox(height: 50,),


              TextFormField(
                decoration: InputDecoration(
                    prefixIcon:Icon(Icons.edit_document),
                    hintText: "Edit Profile",
                    border: OutlineInputBorder()
                ),

              ),
          SizedBox(height: 10,),
          TextFormField(
            decoration: InputDecoration(
                prefixIcon:Icon(Icons.support_outlined),
                hintText: "Supportt",
                border: OutlineInputBorder()
            ),
          ),
              SizedBox(height: 10,),
              TextFormField(
                decoration: InputDecoration(
                    prefixIcon:Icon(Icons.support_agent_outlined),
                    hintText: "Privacy",
                    border: OutlineInputBorder()
                ),

              ),
              SizedBox(height: 10,),
              TextFormField(
                decoration: InputDecoration(

                    hintStyle: TextStyle(color: Colors.orangeAccent),
                    prefixIcon:Icon(Icons.logout,color: Colors.orangeAccent,),
                    hintText: "Logout",
                    border: OutlineInputBorder()
                ),

              ),

            ],
          ),
        ),
      ),
    );
  }
}
