import 'package:flutter/material.dart';
import 'package:protonet_t/Components/rounded_button.dart';
import 'package:protonet_t/constants.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:protonet_t/screens/chat_screen.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';

class LoginScreen extends StatefulWidget {
  static String id = 'login_screen';
  const LoginScreen({super.key});
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {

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
              Hero(
                tag: 'logo',
                child: SizedBox(
                  height: 200.0,
                  child: Image.asset('images/logo.png'),
                ),
              ),
              SizedBox(height: 5.0),
              TextField(
                keyboardType: TextInputType.emailAddress,
                textAlign: TextAlign.center,
                onChanged: (value) {
                  email = value;
                },
                decoration: kTextFieldDecoration.copyWith(
                  hintText: 'Enter your email',
                )
              ),
              SizedBox(
                height: 10.0,
              ),
              TextField(
                  textAlign: TextAlign.center,
                  obscureText: true,
                onChanged: (value) {
                  password = value;
                },
                decoration: kTextFieldDecoration.copyWith(
                  hintText: 'Enter your password',
                )
              ),
              SizedBox(
                height: 24.0,
              ),
              RoundedButton(colour: Color(0xff1f435d),title: 'Log In',
                  onPressed: () async{
                setState(() {
                  showSpinner = true;
                });
                try{
                  await _auth.signInWithEmailAndPassword(email: email!, password: password!);
                  if (!mounted) return;
                  Navigator.pushNamed(context, ChatScreen.id);
                  setState(() {
                    showSpinner = false;
                  });
                }catch(e){
                  // Handle error
                }
                  }
              )
            ],
          ),
        ),
      ),
    );
  }
}
