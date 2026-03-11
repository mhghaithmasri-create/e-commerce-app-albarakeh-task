import 'package:dio/dio.dart';
import 'package:e_commerce/core/config/di.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/login_model.dart';

class AuthService {
  Dio dio = Dio();
  final String baseUrl = "https://dummyjson.com/auth/login";
  late Response response;
  Future<bool> login({required LoginModel loginModel}) async {
    try {
      response = await dio.post(baseUrl, data: loginModel.toMap());
      if (response.statusCode == 200) {
        getIt.get<SharedPreferences>().setString(
          "token",
          response.data["accessToken"],
        );
        getIt.get<SharedPreferences>().setString(
          "refreshtoken",
          response.data["refreshToken"],
        );
        return true;
      } else {
        return false;
      }
    } catch (e) {
      print(e);
      return false;
    }
  }

  void signup() {}
  void signout() {}
}
