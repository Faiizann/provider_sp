// import 'package:flutter/material.dart';
// import 'package:shared_preferences/shared_preferences.dart';

// class AuthProvider with ChangeNotifier {
//   bool isLogin = false;
//   bool isLoading = false;

//   Future<void> loadingLogic() async {
//     isLoading = true;
//     notifyListeners();

//     await Future.delayed(Duration(seconds: 3));
//     isLoading = false;
//     isLogin = true;
//     SharedPreferences sp = await SharedPreferences.getInstance();
//     await sp.setBool('UserLogin', true);
//     notifyListeners();
//   }

//   Future<void> loadingLoginStatus() async {
//     SharedPreferences sp = await SharedPreferences.getInstance();
//     isLogin = sp.getBool('UserLogin') ?? false;
//     notifyListeners();
//   }

//   Future<void> logout() async {
//     isLogin = false;
//     isLoading = false;
//     SharedPreferences sp = await SharedPreferences.getInstance();
//     await sp.clear();
//     notifyListeners();
//   }
// }

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthProvider with ChangeNotifier {
  bool isLogin = false;
  bool isLoading = false;

  Future<void> loadingLogic() async {
    isLoading = true;
    notifyListeners();

    await Future.delayed(Duration(seconds: 3));
    isLoading = false;
    isLogin = true;

    SharedPreferences sp = await SharedPreferences.getInstance();

    await sp.setBool('UserLogin', true);
    notifyListeners();
  }

  Future<void> loadingLoginStatus() async {
    SharedPreferences sp = await SharedPreferences.getInstance();
    isLogin = sp.getBool('UserLogin') ?? false;
    notifyListeners();
  }

  Future<void> logout() async {
    isLogin = false;
    SharedPreferences sp = await SharedPreferences.getInstance();
    await sp.clear();
    notifyListeners();
  }
}
