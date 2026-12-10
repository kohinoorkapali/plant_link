import 'package:flutter/foundation.dart';
import 'package:plant_link/models/user_type_model.dart';

class RegisterModel extends ChangeNotifier{
  UserTypeModel _userType =UserTypeModel.customer;
  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;
  bool _isloading = false;

  UserTypeModel get userType => _userType;
  bool get obscurePassword => _obscurePassword;
  bool get obscureConfirmPassword => _obscureConfirmPassword;
  bool get isLoading => _isloading;
  bool get isNurseryProvider => _userType == UserTypeModel.nurseryProvider;

  void setUserType(UserTypeModel type){
    if(_userType == type)return;
    _userType = type;
    notifyListeners();
  }

  void tooglePasswordVisibility(){
    _obscurePassword =!_obscurePassword;
    notifyListeners();
  }

  void toogleConfirmPasswordVisibility(){
    _obscureConfirmPassword = !_obscureConfirmPassword;
    notifyListeners();
  }

  String? validateFullName( String? value){
    if(value == null || value.trim().isEmpty){
      return 'Please enter your full name';
    }
    return null;
  }

  String? validateEmail(String? value){
    if(value == null || value.trim().isEmpty){
      return'Please enter your email';
    }
    final emailRegex = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');
    if(!emailRegex.hasMatch(value.trim())){
      return 'Please enter your email';
    }
    return null;
  }

  String? validatePaswword(String? value){
    if(value ==null || value.isEmpty){
      return 'Please enter a password';
    }
    if (value.length<6){
      return 'Password must be at aleast 6 characters';
    }
    return null;
  }

  String? validateConfirmPassword(String? value, String password){
    if(value == null || value.isEmpty){
      return 'Please confirm your password';
    }
    if(value != password){
      return 'Password do not match';
    }
    return null;
  }

  String? validateNurseryName(String? value){
    if(value == null || value.trim().isEmpty){
      return 'please enter your nursery name';
    }
    return null;
  }
  

//Fake registration for now
  Future<bool> register({
    required String fullName,
    required String email,
    required String password,
    String? nurseryName,
    String? nurseryLocation,
  })async{
    _isloading = true;
    notifyListeners();

    await Future.delayed(Duration(seconds: 1));

    _isloading=false;
    notifyListeners();
    return true;
  }
}