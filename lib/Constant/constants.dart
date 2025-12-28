import 'package:flutter/material.dart';


// Text Size
class Constant {
  static getTextScale(BuildContext context) {
    return MediaQuery.of(context).textScaleFactor;
  }

  static height(BuildContext context) {
    return MediaQuery.of(context).size.height;
  }

  static width(BuildContext context) {
    return MediaQuery.of(context).size.width;
  }

  static double? Latitude;
  static double? Longitude;

}
