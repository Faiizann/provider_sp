import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_sp/auth_provider.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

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
          Center(child: Icon(Icons.login_sharp, size: 100, color: Colors.grey)),
          SizedBox(height: 60),
          Center(
            child: Consumer<AuthProvider>(
              builder: (context, auth, child) {
                return auth.isLoading
                    ? CircularProgressIndicator(color: Colors.grey)
                    : ElevatedButton(
                        onPressed: () {
                          auth.isLoading;
                         auth.loadingLogic();
                        },
                        child: Text('Login'),
                      );
              },
            ),
          ),
        ],
      ),
    );
  }
}
