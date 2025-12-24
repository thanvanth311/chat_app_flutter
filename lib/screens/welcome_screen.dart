import 'package:flutter/material.dart';
import 'package:protonet_t/Components/rounded_button.dart';
import '../constants.dart';
import 'package:protonet_t/screens/login_screen.dart';
import 'package:protonet_t/screens/registration_screen.dart';
import 'package:animated_text_kit/animated_text_kit.dart';

class WelcomeScreen extends StatefulWidget {
  static String id = 'welcome_screen';

  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen>
    with TickerProviderStateMixin {
  late AnimationController controller;

  @override
  void initState() {
    super.initState();

    controller = AnimationController(
      duration: Duration(seconds: 1),
      vsync: this,
      upperBound: 300,
    );
    controller.forward();
    controller.addListener(() {
      setState(() {});
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.teal[50],
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Column(
              children: <Widget>[
                Hero(
                  tag: 'logo',
                  child: SizedBox(
                    height: controller.value,
                    child: Image.asset('images/logo.png'),
                  ),
                ),
                SizedBox(height: 2.0),
                DefaultTextStyle(
                  style: kDotTextStyle,
                  child: AnimatedTextKit(
                    animatedTexts: [
                      ScrambleAnimatedText(
                        'PROTONET-T',
                        speed: const Duration(milliseconds: 200),
                      ),
                    ],
                    isRepeatingAnimation: false,
                    repeatForever: false,
                  ),
                ),
              ],
            ),
            SizedBox(height: 48.0),
            RoundedButton(colour: Color(0xff1f435d),title: 'Log In', onPressed:() {Navigator.pushNamed(context,LoginScreen.id);}),
            RoundedButton(colour: Color(0xff1f435d),title: 'Registration', onPressed:(){Navigator.pushNamed(context, RegistrationScreen.id);})
          ],
        ),
      ),
    );
  }
}


// #c1d8aa
// #1f435d
// #84B4A7
// color:Color(0xff838FAA);
// (0xffD8D8C9)
