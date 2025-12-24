import 'package:flutter/material.dart';

const kMessageTextStyle = TextStyle(
  fontFamily: "Jersey_20",
  fontSize: 15.0,
  color: Colors.white,
);

const kDotTextStyle = TextStyle(
  fontFamily: "Doto",
  color: Color(0xff1E1F22),
  fontWeight: FontWeight.w400,
  fontSize: 42.0,
);

const kSendButtonTextStyle = TextStyle(
  color: Colors.lightBlueAccent,
  fontWeight: FontWeight.bold,
  fontSize: 18.0,
);

const kMessageTextFieldDecoration = InputDecoration(
  contentPadding: EdgeInsets.symmetric(vertical: 10.0, horizontal: 20.0),
  hintText: 'Type your message here...',
  border: InputBorder.none,
);

const kMessageContainerDecoration = BoxDecoration(
  border: Border(top: BorderSide(color: Colors.lightBlueAccent, width: 2.0)),
);

const kTextFieldDecoration = InputDecoration(
  hintText: 'Enter a Value',
  contentPadding: EdgeInsets.symmetric(vertical: 10.0, horizontal: 20.0),
  border: OutlineInputBorder(
    borderRadius: BorderRadius.all(Radius.circular(32.0)),
  ),
  enabledBorder: OutlineInputBorder(
    borderSide: BorderSide(color: Color(0xff00cfd8), width: 1.2),
    borderRadius: BorderRadius.all(Radius.circular(32.0)),
  ),
  focusedBorder: OutlineInputBorder(
    borderSide: BorderSide(color: Color(0xff00cfd8), width: 3.0),
    borderRadius: BorderRadius.all(Radius.circular(32.0)),
  ),
);
