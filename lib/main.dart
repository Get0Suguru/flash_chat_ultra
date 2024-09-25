import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flash_chat_ultra/screens/welcome_screen.dart';
import 'package:flash_chat_ultra/screens/login_screen.dart';
import 'package:flash_chat_ultra/screens/registration_screen.dart';
import 'package:flash_chat_ultra/screens/chat_screen.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(FlashChat());
}

class FlashChat extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(

      initialRoute: WelcomeScreen.route,
      routes: {
        WelcomeScreen.route : (context) => WelcomeScreen(),
        RegistrationScreen.route : (context) => RegistrationScreen(),
        LoginScreen.route : (context) => LoginScreen(),
        ChatScreen.route : (context) => ChatScreen(),
      },
    );
  }
}
