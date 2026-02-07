import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_sp/auth_provider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.teal,
        title: Text('Welcome '),
        centerTitle: true,
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(child: Icon(Icons.home,size: 100,color: Colors.grey,)),
          SizedBox(height: 60,),
          Center(
            child: ElevatedButton(
              onPressed: () {
                Provider.of<AuthProvider>(context, listen: false).logout();
              },
              child: Text('Logout'),
            ),
          ),
        ],
      ),
    );
  }
}
