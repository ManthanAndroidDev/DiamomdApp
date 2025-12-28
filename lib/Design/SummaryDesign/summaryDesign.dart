import 'package:diamondapp/Constant/colors.dart';
import 'package:diamondapp/Constant/constants.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'EmployeeSummaryDesign/employeeSummaryDesign.dart';

class SummaryDesign extends StatefulWidget {
  const SummaryDesign({super.key});

  @override
  State<SummaryDesign> createState() => _SummaryDesignState();
}

class _SummaryDesignState extends State<SummaryDesign> {
  String selectedMonth = 'December';
  final List<String> months = [
    'January',
    'February',
    'March',
    'April',
    'May',
    'June',
    'July',
    'August',
    'September',
    'October',
    'November',
    'December',
  ];

  int selectedYear = 2025;
  final List<int> years = [2023, 2024, 2025, 2026, 2027];

  String selectedWorker = 'All Workers';
  final List<String> workers = [
    'All Workers',
    'Sanjay',
    'Ramesh',
    'Anil',
    'Vikram',
  ];

  String selectedDiamondType = '3EX';
  final List<String> diamondTypes = ['VG', '3EX'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: appWhiteContainer,
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(kToolbarHeight),
        child: Container(
          decoration: BoxDecoration(
            color: appWhiteContainer,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.15),
                blurRadius: 2,
                offset: Offset(0, 1), // only bottom
              ),
            ],
          ),
          child: AppBar(
            automaticallyImplyLeading: false,
            backgroundColor: appPrimaryBlackColor,
            surfaceTintColor: appPrimaryBlackColor,
            centerTitle: true,
            title: Text(
              'Summary',
              style: GoogleFonts.lexendDeca(
                color: appWhiteText,
                fontSize: 16 / Constant.getTextScale(context),
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ),
      ),
      body: Column(
        children: [
          const SizedBox(height: 16),
          topDropdowns(),
          const SizedBox(height: 16),
          Expanded(child: workListOfEmployee()),
        ],
      ),
    );
  }

  Widget topDropdowns() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal, // ✅ horizontal scroll
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: [
          monthDropdown(),
          const SizedBox(width: 12),
          yearDropdown(),
          const SizedBox(width: 12),
          workerDropdown(),
          const SizedBox(width: 12),
          diamondTypeDropdown(),
        ],
      ),
    );
  }

  Widget workListOfEmployee() {
    return ListView.builder(
      itemCount: 6,
      itemBuilder: (context, index) {
        return Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
          child: GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => EmployeeSummaryDesign(
                    workerId: 1,
                    workerName: 'Sanjay Vishwakarma',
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

                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Sanjay Vishwakarma',
                            style: GoogleFonts.lexendDeca(
                              fontSize: 14 / Constant.getTextScale(context),
                              fontWeight: FontWeight.w600,
                              color: appTextGray900Color,
                            ),
                          ),
                          Text(
                            'Month: December 2025',
                            style: GoogleFonts.lexendDeca(
                              fontSize: 12 / Constant.getTextScale(context),
                              fontWeight: FontWeight.w400,
                              color: appTextNeutralGray400Color,
                            ),
                          ),
                        ],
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

  Widget monthDropdown() {
    return DropdownButtonHideUnderline(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.12),
              blurRadius: 4,
              offset: const Offset(0, 1),
            ),
          ],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset('images/calendar.png', height: 18, width: 18),

            const SizedBox(width: 6),

            DropdownButton<String>(
              value: selectedMonth,
              isDense: true,
              itemHeight: null,
              dropdownColor: appWhiteContainer,
              borderRadius: BorderRadius.circular(12),
              icon: const Icon(
                Icons.keyboard_arrow_down_rounded,
                size: 20,
                color: Color(0xFF1E2746),
              ),
              style: GoogleFonts.lexendDeca(
                color: appTextDark800Color,
                fontSize: 13 / Constant.getTextScale(context),
                fontWeight: FontWeight.w400,
                height: 1.2,
              ),
              items: months
                  .map(
                    (month) => DropdownMenuItem<String>(
                      value: month,
                      child: Text(month),
                    ),
                  )
                  .toList(),
              onChanged: (value) {
                setState(() {
                  selectedMonth = value!;
                });
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget yearDropdown() {
    return DropdownButtonHideUnderline(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.12),
              blurRadius: 4,
              offset: const Offset(0, 1),
            ),
          ],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset('images/calendar.png', height: 18, width: 18),

            const SizedBox(width: 6),

            DropdownButton<int>(
              value: selectedYear,
              isDense: true,
              itemHeight: null,
              dropdownColor: appWhiteContainer,
              borderRadius: BorderRadius.circular(12),
              icon: const Icon(
                Icons.keyboard_arrow_down_rounded,
                size: 20,
                color: Color(0xFF1E2746),
              ),
              style: GoogleFonts.lexendDeca(
                fontSize: 13 / Constant.getTextScale(context),
                fontWeight: FontWeight.w400,
                color: appTextDark800Color,
                height: 1.2,
              ),
              items: years
                  .map(
                    (year) => DropdownMenuItem<int>(
                      value: year,
                      child: Text(year.toString()),
                    ),
                  )
                  .toList(),
              onChanged: (value) {
                setState(() {
                  selectedYear = value!;
                });
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget workerDropdown() {
    return DropdownButtonHideUnderline(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.12),
              blurRadius: 4,
              offset: const Offset(0, 1),
            ),
          ],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.person_outline,
              size: 18,
              color: Color(0xFF1E2746),
            ),

            const SizedBox(width: 6),

            DropdownButton<String>(
              value: selectedWorker,
              isDense: true,
              itemHeight: null,
              dropdownColor: appWhiteContainer,
              borderRadius: BorderRadius.circular(12),
              icon: const Icon(
                Icons.keyboard_arrow_down_rounded,
                size: 20,
                color: Color(0xFF1E2746),
              ),
              style: GoogleFonts.lexendDeca(
                fontSize: 13 / Constant.getTextScale(context),
                fontWeight: FontWeight.w400,
                color: appTextDark800Color,
                height: 1.2,
              ),
              items: workers
                  .map(
                    (worker) => DropdownMenuItem<String>(
                      value: worker,
                      child: Text(worker),
                    ),
                  )
                  .toList(),
              onChanged: (value) {
                setState(() {
                  selectedWorker = value!;
                });
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget diamondTypeDropdown() {
    return DropdownButtonHideUnderline(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.12),
              blurRadius: 4,
              offset: const Offset(0, 1),
            ),
          ],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.diamond, size: 18, color: Color(0xFF1E2746)),

            const SizedBox(width: 6),

            DropdownButton<String>(
              value: selectedDiamondType,
              isDense: true,
              itemHeight: null,
              dropdownColor: appWhiteContainer,
              borderRadius: BorderRadius.circular(12),
              icon: const Icon(
                Icons.keyboard_arrow_down_rounded,
                size: 20,
                color: Color(0xFF1E2746),
              ),
              style: GoogleFonts.lexendDeca(
                fontSize: 13 / Constant.getTextScale(context),
                fontWeight: FontWeight.w400,
                color: appTextDark800Color,
                height: 1.2,
              ),
              items: diamondTypes
                  .map(
                    (worker) => DropdownMenuItem<String>(
                      value: worker,
                      child: Text(worker),
                    ),
                  )
                  .toList(),
              onChanged: (value) {
                setState(() {
                  selectedDiamondType = value!;
                });
              },
            ),
          ],
        ),
      ),
    );
  }
}
