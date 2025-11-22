import 'package:dio/dio.dart';
import 'package:login_provider_api/models/user_model.dart';

class UserService {
  static Dio dio = Dio();

  static Future<UserModel> LoginService(String email, String Password) async {
    try {
      Response response = await dio.post(
        "https://malak.free.beeceptor.com",
        data: {"email": email, "password": Password},
      );
      return UserModel.fromJson(response.data);
    } on DioException catch (error) {
      throw Exception(error);
    } catch (e) {
      throw Exception(e);
    }
  }
}
