import 'package:diamondapp/Constant/colors.dart';
import 'package:diamondapp/Constant/constants.dart';
import 'package:diamondapp/Design/HomeDesign/homeDesign.dart';
import 'package:diamondapp/Design/MastersDesign/mastersDesign.dart';
import 'package:diamondapp/Design/SummaryDesign/summaryDesign.dart';
import 'package:flutter/material.dart';

class BottomNavigationBarPage extends StatefulWidget {
  int selectedIndex = 0;

  BottomNavigationBarPage({super.key, required this.selectedIndex});

  @override
  State<BottomNavigationBarPage> createState() =>
      _BottomNavigationBarPageState();
}

class _BottomNavigationBarPageState extends State<BottomNavigationBarPage> {
  int _selectedIndex = 0;

  static final List<Widget> _widgetOptions = <Widget>[
    HomeDesign(),
    SummaryDesign(),
    MastersDesign(),
  ];

  @override
  void initState() {
    super.initState();
    _selectedIndex = widget.selectedIndex;
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    // Responsive values
    final iconSize = screenWidth * 0.07; // Adjust as needed
    final fontSize = screenHeight * 0.016;
    return Scaffold(
      extendBodyBehindAppBar: false,
      extendBody: false,
      backgroundColor: appWhiteContainer,
      body: Center(child: _widgetOptions.elementAt(_selectedIndex)),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: appWhiteContainer,
          boxShadow: [
            BoxShadow(
              color: appWhiteContainer,
              // Adjust opacity as needed
              blurRadius: 2,
              offset: const Offset(0, -3),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: const BorderRadius.only(
            topRight: Radius.circular(22),
            topLeft: Radius.circular(22),
          ),
          clipBehavior: Clip.hardEdge,
          child: Theme(
            data: Theme.of(context).copyWith(
              splashColor: Colors.transparent,
              highlightColor: Colors.transparent,
            ),
            child: BottomNavigationBar(
              backgroundColor: appPrimaryBlackColor,
              items: <BottomNavigationBarItem>[
                BottomNavigationBarItem(
                  icon: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 5,
                      vertical: 6,
                    ),
                    child: Image.asset(
                      _selectedIndex == 0
                          ? 'images/homeSelected.png'
                          : 'images/unselectedHome.png',
                      height: iconSize,
                      width: iconSize,
                      color: _selectedIndex == 0
                          ? appWhiteContainer
                          : Colors.grey,
                    ),
                  ),
                  label: 'Home',
                ),
                BottomNavigationBarItem(
                  icon: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 5,
                      vertical: 6,
                    ),
                    child: Image.asset(
                      _selectedIndex == 1
                          ? 'images/summarySelected.png'
                          : 'images/unselectedSummary.png',
                      height: iconSize,
                      width: iconSize,
                      color: _selectedIndex == 1
                          ? appWhiteContainer
                          : Colors.grey,
                    ),
                  ),
                  label: 'Summary',
                ),
                BottomNavigationBarItem(
                  icon: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 5,
                      vertical: 6,
                    ),
                    child: Image.asset(
                      _selectedIndex == 2
                          ? 'images/masterSelected.png'
                          : 'images/unselectedMaster.png',
                      height: iconSize,
                      width: iconSize,
                      color: _selectedIndex == 2
                          ? appWhiteContainer
                          : Colors.grey,
                    ),
                  ),
                  label: 'Masters',
                ),
              ],
              type: BottomNavigationBarType.fixed,
              currentIndex: _selectedIndex,
              selectedItemColor: appWhiteContainer,
              unselectedItemColor: Colors.grey,
              selectedLabelStyle: TextStyle(
                fontWeight: FontWeight.w500,
                fontFamily: "BasisGrotesqueArabicPro",
                fontSize: 12 / Constant.getTextScale(context),
                color: appWhiteContainer,
              ),
              unselectedLabelStyle: TextStyle(
                fontWeight: FontWeight.w500,
                fontFamily: "BasisGrotesqueArabicPro",
                fontSize: 12 / Constant.getTextScale(context),
                color: Colors.grey,
              ),
              onTap: _onItemTapped,
              elevation: 5,
              showSelectedLabels: true,
              showUnselectedLabels: true,
            ),
          ),
        ),
      ),
    );
  }
}
