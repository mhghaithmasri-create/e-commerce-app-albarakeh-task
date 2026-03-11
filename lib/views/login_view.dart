import 'package:e_commerce/core/blocs/bloc/user_session_bloc.dart';
import 'package:e_commerce/core/services/user_session_service.dart';
import 'package:e_commerce/core/config/di.dart';
import 'package:e_commerce/models/login_model.dart';
import 'package:e_commerce/services/auth_service.dart';
import 'package:e_commerce/views/home_view.dart';
import 'package:e_commerce/views/nav_bar_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LoginView extends StatelessWidget {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    TextEditingController emailcontroller = TextEditingController(
      text: "emilys",
    );
    TextEditingController passcontroller = TextEditingController(
      text: "emilyspass",
    );
    return BlocProvider(
      create: (context) => UserSessionBloc(
        getIt.get<UserSessionService>(),
        getIt.get<AuthService>(),
      ),
      child: Builder(
        builder: (context) {
          return Scaffold(
            body: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 40),
                  Text(
                    'Login to your account',
                    style: TextStyle(
                      color: Color(0xff1A1A1A),
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 10),
                  Text(
                    'It’s great to see you again.',
                    style: TextStyle(color: Color(0xff808080), fontSize: 17),
                  ),

                  SizedBox(height: 10),
                  Text("Email"),
                  SizedBox(height: 10),
                  TextField(
                    controller: emailcontroller,
                    decoration: InputDecoration(
                      hint: Text('Enter your email address'),
                      border: OutlineInputBorder(),
                    ),
                  ),
                  SizedBox(height: 20),
                  Text("Password"),
                  SizedBox(height: 10),
                  TextField(
                    controller: passcontroller,
                    decoration: InputDecoration(
                      hint: Text('Enter your passowrd'),
                      suffixIcon: Icon(Icons.visibility_off_outlined),
                      border: OutlineInputBorder(),
                    ),
                  ),
                  SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text('Forgot your password?'),
                      TextButton(
                        onPressed: () {},
                        child: Text('Reset your passowrd'),
                      ),
                    ],
                  ),
                  SizedBox(height: 10),
                  BlocConsumer<UserSessionBloc, UserSessionState>(
                    listener: (context, state) {
                      if (state is AuthSuccess) {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(builder: (context) => NavBarView()),
                        );
                      } else if (state is AuthError) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(state.errorMessage),
                            backgroundColor: Colors.red,
                          ),
                        );
                      }
                    },
                    builder: (context, state) {
                      if (state is AuthLoading) {
                        return Center(child: CircularProgressIndicator());
                      } else {
                        return SizedBox(
                          width: 340,
                          height: 54,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Color(0xffCCCCCC),
                            ),
                            onPressed: () async {
                              context.read<UserSessionBloc>().add(
                                LoginEvent(
                                  loginModel: LoginModel(
                                    username: emailcontroller.text,
                                    password: passcontroller.text,
                                  ),
                                ),
                              );
                            },
                            child: Center(
                              child: Text(
                                "Login",
                                style: TextStyle(color: Colors.white),
                              ),
                            ),
                          ),
                        );
                      }
                    },
                  ),
                  SizedBox(height: 30),
                  Center(child: Text('Or')),
                  SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(fixedSize: Size(370, 50)),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset('assets/images/google_icon.png'),
                        SizedBox(width: 10),
                        Text(
                          'login with Google',
                          style: TextStyle(
                            color: Color(0xff1A1A1A),
                            fontSize: 20,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 30),
                  ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      fixedSize: Size(370, 50),
                      backgroundColor: Color(0xff1877F2),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset('assets/images/facebook_icon.png'),
                        SizedBox(width: 10),
                        Text(
                          'login with Google',
                          style: TextStyle(color: Colors.white, fontSize: 20),
                        ),
                      ],
                    ),
                  ),
                  Spacer(),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text('Dont\'t have an account?'),
                      TextButton(onPressed: () {}, child: Text('Join')),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
