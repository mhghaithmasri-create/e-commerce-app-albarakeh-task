import 'package:e_commerce/core/services/user_session_service.dart';
import 'package:e_commerce/services/auth_service.dart';
import 'package:e_commerce/services/product_service.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

GetIt getIt = GetIt.instance;

Future<void> setup() async {
  // ! SharedPreferences
  getIt.registerSingleton(await SharedPreferences.getInstance());
  // ! UserSessionService
  getIt.registerSingleton(
    UserSessionService(sharedPreferences: getIt<SharedPreferences>()),
  );
  getIt.registerSingleton(AuthService());
  getIt.registerSingleton(ProductService());
}
