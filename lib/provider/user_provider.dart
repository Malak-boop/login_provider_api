import 'dart:developer';

import 'package:flutter/cupertino.dart';
import 'package:login_provider_api/models/user_model.dart';
import 'package:login_provider_api/service/services.dart';

class UserProvider extends ChangeNotifier {
  UserModel?userModel;

  Future<void> login(String email, String Password) async
  {
    userModel = await UserService.LoginService(email, Password);
  }
}