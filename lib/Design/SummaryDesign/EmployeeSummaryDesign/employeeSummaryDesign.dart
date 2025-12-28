import 'package:diamondapp/Constant/colors.dart';
import 'package:diamondapp/Constant/constants.dart';
import 'package:diamondapp/Design/HomeDesign/EditTodayWorkDesign/editTodayWorkDesign.dart';
import 'package:diamondapp/databaseService.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'SummaryDetailsDesign/summaryDetailsDesign.dart';

class EmployeeSummaryDesign extends StatefulWidget {
  final int workerId;
  final String workerName;

  const EmployeeSummaryDesign({
    super.key,
    required this.workerId,
    required this.workerName,
  });

  @override
  State<EmployeeSummaryDesign> createState() => _EmployeeSummaryDesignState();
}

class _EmployeeSummaryDesignState extends State<EmployeeSummaryDesign> {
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

  List<Map<String, dynamic>> dailySummaries = [];
  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    _loadDailySummaries();
  }

  Future<void> _loadDailySummaries() async {
    setState(() {
      isLoading = true;
    });

    try {
      // Get month number
      int monthNumber = months.indexOf(selectedMonth) + 1;

      // Get all dates in the selected month/year
      int daysInMonth = DateTime(selectedYear, monthNumber + 1, 0).day;

      List<Map<String, dynamic>> summaries = [];

      for (int day = 1; day <= daysInMonth; day++) {
        final date = DateTime(selectedYear, monthNumber, day);
        final dateStr =
            '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';

        // Get work entries for this date
        final entries = await DatabaseService.instance
            .getDailyWorksByWorkerAndDate(widget.workerId, dateStr);

        // Only add if there are entries for this date
        if (entries.isNotEmpty) {
          int totalNang = entries.length;
          double totalCarat = 0.0;
          double totalAmount = 0.0;

          for (var entry in entries) {
            totalCarat += entry.size;
            totalAmount += entry.price;
          }

          summaries.add({
            'date': date,
            'dateStr': dateStr,
            'totalNang': totalNang,
            'totalCarat': totalCarat,
            'totalAmount': totalAmount,
          });
        }
      }

      setState(() {
        dailySummaries = summaries;
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        isLoading = false;
      });
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error loading summaries: ${e.toString()}'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  String _formatDate(DateTime date) {
    return '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year.toString().substring(2)}';
  }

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
            leading: IconButton(
              icon: Icon(Icons.arrow_back, color: appWhiteContainer),
              onPressed: () {
                Navigator.pop(context);
              },
            ),
            title: Text(
              '${widget.workerName} Summary',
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 16),
          topDropdowns(),
          const SizedBox(height: 16),
          Expanded(child: dayWiseWorkList()),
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
        ],
      ),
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
                _loadDailySummaries();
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
                _loadDailySummaries();
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget dayWiseWorkList() {
    if (isLoading) {
      return Center(child: CircularProgressIndicator(color: appBrownBorder));
    }

    if (dailySummaries.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(32.0),
          child: Text(
            'No work entries found for ${selectedMonth} ${selectedYear}',
            style: GoogleFonts.lexendDeca(
              fontSize: 14 / Constant.getTextScale(context),
              fontWeight: FontWeight.w400,
              color: appTextNeutralGray400Color,
            ),
            textAlign: TextAlign.center,
          ),
        ),
      );
    }

    return ListView.builder(
      itemCount: dailySummaries.length,
      itemBuilder: (context, index) {
        final summary = dailySummaries[index];
        final date = summary['date'] as DateTime;

        return Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
          child: GestureDetector(
            onTap: () async {
              final result = await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => SummaryDetailsDesign(
                    workerId: widget.workerId,
                    workerName: widget.workerName,
                    selectedDate: date,
                  ),
                ),
              );

              // Reload if data was updated
              if (result == true) {
                _loadDailySummaries();
              }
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
                      Expanded(
                        child: Text(
                          _formatDate(date),
                          style: GoogleFonts.lexendDeca(
                            fontSize: 14 / Constant.getTextScale(context),
                            fontWeight: FontWeight.w600,
                            color: appTextGray900Color,
                          ),
                        ),
                      ),

                      GestureDetector(
                        onTap: () async {
                          final result = await Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => EditTodayWorkDesign(
                                workerId: widget.workerId,
                                workerName: widget.workerName,
                                selectedDate: date,
                              ),
                            ),
                          );

                          // Reload if data was updated
                          if (result == true) {
                            _loadDailySummaries();
                          }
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
                              summary['totalNang'].toString(),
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
                              (summary['totalCarat'] as double).toStringAsFixed(
                                2,
                              ),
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
                              '₹${(summary['totalAmount'] as double).toStringAsFixed(2)}',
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
