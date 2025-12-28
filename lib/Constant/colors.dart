import 'dart:ui';

// Text Color
Color appWhiteText = HexColor('FFFFFF');
Color appBlackText = HexColor('000000');
Color appPrimaryBlackColor = HexColor('181818');
Color appTextBrownColor = HexColor('303030');
Color appTextGray900Color = HexColor('181D27');
Color appTextNeutralGray800Color = HexColor('323F4B');
Color appTextGray700Color = HexColor('303030');
Color appTextNeutralGray400Color = HexColor('7B8794');
Color appTextDark800Color = HexColor('303030');
Color appTextOrangeColor = HexColor('FF8D28');
Color appTextBlueDarkColor = HexColor('021D40');
Color appTextLightModeAdd01Color = HexColor('191D31');

// Border Color
Color appGreyBorder = HexColor('CBD2D9');
Color appGreyAnotherBorder = HexColor('DADADA');
Color appLightGreyBorder = HexColor('E3E7EB');
Color appBlueBorder = HexColor('E3E9FF');
Color appBrownBorder = HexColor('A37F71');

// Circular Progress Indicator Color
Color progressIndicatorColor = HexColor('181818');

// Container Color
Color appWhiteContainer = HexColor('FFFFFF');
Color appBlackContainer = HexColor('000000');
Color appLightGreyContainer = HexColor('F6F6F8');
Color appLightGreyAnotherContainer = HexColor('F7F8F9');
Color appLightBrownContainer = HexColor('F6F6F8');
Color appNeutralGrey100Container = HexColor('F5F7FA');
Color appHomeScreenContainer = HexColor('313640');

// Divider Color
Color appLightGreyDivider = HexColor('E5E5E5');

class HexColor extends Color {
  static int _getColorFromHex(String hexColor) {
    hexColor = hexColor.toUpperCase().replaceAll("#", "");
    if (hexColor.length == 6) {
      hexColor = "FF$hexColor";
    }
    return int.parse(hexColor, radix: 16);
  }

  HexColor(final String hexColor) : super(_getColorFromHex(hexColor));
}
