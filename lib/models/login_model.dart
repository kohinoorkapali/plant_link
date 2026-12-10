import 'package:flutter/material.dart';

class LoginModel extends ChangeNotifier{
  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? validateEmail(String? value){
    if(value == null || value.trim().isEmpty){
      return 'please eneter your email';
    }
    final emailRegex = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');
    if(!emailRegex.hasMatch(value.trim())){
      return 'Please enter a valid email';
    }
    return null;
  }
  String? validatePassword(String? value){
    if(value==null || value.isEmpty){
      return 'Please enter your password';
    }
    return null;
  }
  Future<bool> login({
    required String email,
    required String gpassword
  })async{
    _isLoading = true;
    notifyListeners();

    await Future.delayed(Duration(seconds: 1));

    _isLoading = false;
    notifyListeners();
    return true;
  }
}