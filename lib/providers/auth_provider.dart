import 'package:demo_ecommerce/models/auth_model.dart';
import 'package:demo_ecommerce/services/auth_service.dart';
import 'package:flutter/cupertino.dart';

class AuthProvider extends ChangeNotifier {
  AuthModel? authModel;

  Future<bool> signup({
    required String name,
    required String email,
    required String phone,
    required String password,
  }) async {
    final response = await AuthService.signup(
      name: name,
      email: email,
      phone: phone,
      password: password,
    );
    authModel = response;
    return response.status;
  }

  Future<bool> login({
    
    required String email,
   
    required String password,
  }) async {
    final response = await AuthService.login(
     
      email: email,
     
      password: password,
    );
    authModel = response;
    return response.status;
  }
}
