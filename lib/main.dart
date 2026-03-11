import 'package:e_commerce/blocs/back_search_bloc/backsearch_bloc.dart';
import 'package:e_commerce/blocs/cart_bloc/cart_bloc.dart';
import 'package:e_commerce/blocs/favorite_bloc/favorite_bloc.dart';
import 'package:e_commerce/core/blocs/bloc/user_session_bloc.dart';
import 'package:e_commerce/core/config/di.dart';
import 'package:e_commerce/core/services/user_session_service.dart';
import 'package:e_commerce/models/product_model.dart';
import 'package:e_commerce/services/auth_service.dart';
import 'package:e_commerce/services/cart_local_data_source.dart';
import 'package:e_commerce/views/login_view.dart';
import 'package:e_commerce/views/nav_bar_view.dart';
import 'package:e_commerce/views/onboarding_view.dart';
import 'package:e_commerce/views/splash_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';

TextEditingController searchcontroller = TextEditingController();
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  Hive.registerAdapter(ProductModelAdapter());
  await setup();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // getIt<SharedPreferences>().clear();
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => BacksearchBloc()),
        BlocProvider(
          create: (context) => FavoriteBloc()..add(InitializeFavoriteList()),
        ),
        BlocProvider(
          create: (context) =>
              CartBloc(cartLocalDataSource: CartLocalDataSource())
                ..add(InitiliazeCart()),
        ),
        BlocProvider(
          create: (context) => UserSessionBloc(
            getIt<UserSessionService>(),
            getIt.get<AuthService>(),
          )..add(UserSessionCheckStatus()),
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: BlocBuilder<UserSessionBloc, UserSessionState>(
          builder: (context, state) {
            switch (state) {
              case UserSessionInitial():
                return SplashView();
              case UserFirstTimeState():
                return OnboardingView();
              case UserAuthenticated():
                return NavBarView();
              case UserUnAuth():
                return LoginView();
              case AuthSuccess():
                return NavBarView();
              default:
                return Scaffold(body: Center(child: Text('UnKnown Page')));
            }
          },
        ),
      ),
    );
  }
}
