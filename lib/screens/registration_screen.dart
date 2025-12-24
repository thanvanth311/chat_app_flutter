import 'package:flutter/material.dart';
import 'package:protonet_t/constants.dart';
import 'package:protonet_t/Components/rounded_button.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:protonet_t/screens/chat_screen.dart';
import "package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart";


class RegistrationScreen extends StatefulWidget {

  static String id = 'registration_screen';

  const RegistrationScreen({super.key});

  @override
  State<RegistrationScreen> createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {

  final _auth = FirebaseAuth.instance;
  bool showSpinner = false;
  String? email;
  String? password;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.teal[50],
      body: ModalProgressHUD(
        inAsyncCall: showSpinner,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              Flexible(
                child: Hero(
                  tag: 'logo',
                  child: SizedBox(
                    height: 200.0,
                    child: Image.asset('images/logo.png'),
                  ),
                ),
              ),
              SizedBox(
                height: 5.0,
              ),
              TextField(
                  keyboardType: TextInputType.emailAddress,
                  textAlign: TextAlign.center,
                onChanged: (value) {
                  email = value;
                },
                decoration: kTextFieldDecoration.copyWith(
                  hintText: 'Enter your email',)          
              ),
              SizedBox(
                height: 8.0,
              ),
              TextField(
                  textAlign: TextAlign.center,
                  obscureText: true,
                onChanged: (value) {
                  password = value;
                },
                decoration: kTextFieldDecoration.copyWith(
                  hintText: 'Enter your password',)    
              ),
              SizedBox(
                height: 24.0,
              ),
              RoundedButton(colour: Color(0xff1f435d),title: 'Register',
                  onPressed: ()async {
                setState(() {
                  showSpinner = true;
                });
                try {
                  await _auth.createUserWithEmailAndPassword(
                      email: email!, password: password!);
                  if (!mounted) return;
                  Navigator.pushNamed(context, ChatScreen.id);
        
                  setState(() {
                    showSpinner = false;
                  });
                }
                catch (e) {
                  print(e);
                }
              })
            ],
          ),
        ),
      ),
    );
  }
}
