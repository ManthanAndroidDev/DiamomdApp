import 'package:diamondapp/Constant/colors.dart';
import 'package:diamondapp/Constant/constants.dart';
import 'package:diamondapp/Design/HomeDesign/AddTodayWorkDesign/addTodayWorkDesign.dart';
import 'package:diamondapp/Design/HomeDesign/EditTodayWorkDesign/editTodayWorkDesign.dart';
import 'package:diamondapp/Design/SummaryDesign/EmployeeSummaryDesign/SummaryDetailsDesign/summaryDetailsDesign.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class HomeDesign extends StatefulWidget {
  const HomeDesign({super.key});

  @override
  State<HomeDesign> createState() => _HomeDesignState();
}

class _HomeDesignState extends State<HomeDesign> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: appWhiteContainer,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(62),
        child: Container(
          decoration: BoxDecoration(
            color: appWhiteContainer,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.15),
                blurRadius: 2,
                offset: Offset(0, 1),
              ),
            ],
          ),
          child: AppBar(
            backgroundColor: appPrimaryBlackColor,
            automaticallyImplyLeading: false,
            title: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Image.asset(
                      'images/brownDiamond.png',
                      width: MediaQuery.of(context).size.width * 0.07,
                    ),
                    SizedBox(width: 12),
                    Text(
                      'DIAMOND',
                      style: GoogleFonts.lexendDeca(
                        color: appWhiteText,
                        fontSize: 16 / Constant.getTextScale(context),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: appWhiteContainer,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Image.asset('images/calendar.png', height: 20, width: 20),

                      SizedBox(width: 6),

                      Text(
                        '13/12/25',
                        style: TextStyle(
                          fontSize: 14 / Constant.getTextScale(context),
                          fontWeight: FontWeight.w500,
                          color: appTextDark800Color,
                        ),
                      ),

                      SizedBox(width: 6),

                      Icon(
                        Icons.keyboard_arrow_down,
                        size: 22,
                        color: Colors.black,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            topContainer(),
            SizedBox(height: 22),
            addTodayWork(),
            SizedBox(height: 12),
            workListOfEmployee(),
          ],
        ),
      ),
    );
  }

  Widget topContainer() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Container(
              padding: const EdgeInsets.fromLTRB(8, 6, 16, 6),
              decoration: BoxDecoration(
                color: appHomeScreenContainer,
                borderRadius: BorderRadius.circular(18),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.15),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '19.94',
                        style: GoogleFonts.lexendDeca(
                          color: Colors.white,
                          fontSize: 28 / Constant.getTextScale(context),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(height: 6),
                      Text(
                        'Total Carat',
                        style: GoogleFonts.lexendDeca(
                          color: Colors.white,
                          fontSize: 18 / Constant.getTextScale(context),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),

                  Positioned(
                    top: -10,
                    right: -20,
                    child: Image.asset(
                      'images/containerDiamond.png',
                      height: 40,
                    ),
                  ),
                ],
              ),
            ),
          ),

          SizedBox(width: 16),

          Expanded(
            child: Container(
              padding: const EdgeInsets.fromLTRB(8, 6, 16, 6),
              decoration: BoxDecoration(
                color: appHomeScreenContainer,
                borderRadius: BorderRadius.circular(18),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.15),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '₹5,439',
                        style: GoogleFonts.lexendDeca(
                          color: Colors.white,
                          fontSize: 28 / Constant.getTextScale(context),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(height: 6),
                      Text(
                        'Total Amount',
                        style: GoogleFonts.lexendDeca(
                          color: Colors.white,
                          fontSize: 18 / Constant.getTextScale(context),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),

                  Positioned(
                    top: -10,
                    right: -20,
                    child: Image.asset(
                      'images/containerCurrency.png',
                      height: 40,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget addTodayWork() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            '13/12/25',
            style: GoogleFonts.lexendDeca(
              fontSize: 14 / Constant.getTextScale(context),
              fontWeight: FontWeight.w600,
              color: appTextGray900Color,
            ),
          ),

          GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      AddTodayWorkDesign(selectedDate: DateTime.now()),
                ),
              );
            },
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
              decoration: BoxDecoration(
                border: Border.all(color: appBrownBorder, width: 1.2),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                children: [
                  Container(
                    width: 18,
                    height: 18,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: appLightBrownContainer,
                      shape: BoxShape.circle,
                      border: Border.all(color: appBrownBorder, width: 1.5),
                    ),
                    child: Icon(Icons.add, size: 14, color: appBrownBorder),
                  ),

                  SizedBox(width: 6),
                  Text(
                    "Add Today’s Work",
                    style: GoogleFonts.lexendDeca(
                      fontSize: 12 / Constant.getTextScale(context),
                      fontWeight: FontWeight.w600,
                      color: appBrownBorder,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget workListOfEmployee() {
    return ListView.builder(
      shrinkWrap: true,
      physics: const ScrollPhysics(),
      itemCount: 6,
      itemBuilder: (context, index) {
        return Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
          child: GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => SummaryDetailsDesign(
                    workerId: 1,
                    workerName: 'Sample Worker',
                    selectedDate: DateTime.now(),
                  ),
                ),
              );
            },
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: appBlueBorder, width: 1.2),
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      Container(
                        height: 32,
                        width: 32,
                        decoration: BoxDecoration(
                          color: appNeutralGrey100Container,
                          borderRadius: BorderRadius.circular(6),
                          border: Border.all(
                            color: appLightGreyBorder,
                            width: 1.2,
                          ),
                        ),
                        child: Center(
                          child: Image.asset(
                            'images/proVector.png',
                            height: 20,
                            width: 20,
                          ),
                        ),
                      ),

                      const SizedBox(width: 12),

                      Expanded(
                        child: Text(
                          'Sanjay Vishwakarma',
                          style: GoogleFonts.lexendDeca(
                            fontSize: 14 / Constant.getTextScale(context),
                            fontWeight: FontWeight.w600,
                            color: appTextGray900Color,
                          ),
                        ),
                      ),

                      GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => EditTodayWorkDesign(
                                workerId: 1,
                                workerName: 'Sample Worker',
                                selectedDate: DateTime.now(),
                              ),
                            ),
                          );
                        },
                        child: Image.asset(
                          'images/editIcon.png',
                          height: 20,
                          width: 20,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 4),

                  Divider(color: appLightGreyDivider, thickness: 1),

                  const SizedBox(height: 4),

                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Text(
                              '6',
                              style: GoogleFonts.lexendDeca(
                                fontSize: 13 / Constant.getTextScale(context),
                                fontWeight: FontWeight.w500,
                                color: appTextGray700Color,
                              ),
                            ),
                            SizedBox(height: 4),
                            Text(
                              'Total Nang',
                              style: GoogleFonts.lexendDeca(
                                fontSize: 12 / Constant.getTextScale(context),
                                fontWeight: FontWeight.w400,
                                color: appTextNeutralGray400Color,
                              ),
                            ),
                          ],
                        ),
                      ),

                      Container(
                        height: 36,
                        width: 1,
                        color: Colors.grey.shade300,
                      ),

                      Expanded(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Text(
                              '16.26',
                              style: GoogleFonts.lexendDeca(
                                fontSize: 13 / Constant.getTextScale(context),
                                fontWeight: FontWeight.w500,
                                color: appTextGray700Color,
                              ),
                            ),
                            SizedBox(height: 4),
                            Text(
                              'Total Carat',
                              style: GoogleFonts.lexendDeca(
                                fontSize: 12 / Constant.getTextScale(context),
                                fontWeight: FontWeight.w400,
                                color: appTextNeutralGray400Color,
                              ),
                            ),
                          ],
                        ),
                      ),

                      Container(
                        height: 36,
                        width: 1,
                        color: Colors.grey.shade300,
                      ),

                      Expanded(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Text(
                              '₹2341.12',
                              style: GoogleFonts.lexendDeca(
                                fontSize: 13 / Constant.getTextScale(context),
                                fontWeight: FontWeight.w500,
                                color: appTextGray700Color,
                              ),
                            ),
                            SizedBox(height: 4),
                            Text(
                              'Total Amount',
                              style: GoogleFonts.lexendDeca(
                                fontSize: 12 / Constant.getTextScale(context),
                                fontWeight: FontWeight.w400,
                                color: appTextNeutralGray400Color,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
