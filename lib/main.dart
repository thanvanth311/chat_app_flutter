import 'package:flutter/material.dart';
import 'package:protonet_t/screens/welcome_screen.dart';
import 'package:protonet_t/screens/login_screen.dart';
import 'package:protonet_t/screens/registration_screen.dart';
import 'package:protonet_t/screens/home_screen.dart';
import 'package:protonet_t/screens/chat_screen.dart';
import 'package:firebase_core/firebase_core.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(const ProtonetT());
}

class ProtonetT extends StatelessWidget {
  const ProtonetT({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      initialRoute: WelcomeScreen.id,
      routes: {
        WelcomeScreen.id: (context) => const WelcomeScreen(),
        LoginScreen.id: (context) => const LoginScreen(),
        RegistrationScreen.id: (context) => const RegistrationScreen(),
        HomeScreen.id: (context) => const HomeScreen(),
        ChatScreen.id: (context) => ChatScreen(),
      },
    );
  }
}
