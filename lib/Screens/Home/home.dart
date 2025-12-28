import 'package:diamondapp/Constant/colors.dart';
import 'package:diamondapp/Constant/constants.dart';
import 'package:diamondapp/Design/HomeDesign/AddTodayWorkDesign/addTodayWorkDesign.dart';
import 'package:diamondapp/Design/HomeDesign/EditTodayWorkDesign/editTodayWorkDesign.dart';
import 'package:diamondapp/Design/SummaryDesign/EmployeeSummaryDesign/SummaryDetailsDesign/summaryDetailsDesign.dart';
import 'package:diamondapp/Screens/Home/homeBloc.dart';
import 'package:diamondapp/databaseService.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  late HomeBloc homeBloc;
  DateTime selectedDate = DateTime.now();
  List<Map<String, dynamic>> workerSummaries = [];
  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    homeBloc = HomeBloc();
    homeBloc.add(HomeLoadEvent());
    _loadWorkerSummaries();
  }

  Future<void> _loadWorkerSummaries() async {
    setState(() {
      isLoading = true;
    });

    try {
      final dateStr =
          '${selectedDate.year}-${selectedDate.month.toString().padLeft(2, '0')}-${selectedDate.day.toString().padLeft(2, '0')}';
      final summaries = await DatabaseService.instance.getWorkerDailySummary(
        dateStr,
      );

      setState(() {
        workerSummaries = summaries;
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        isLoading = false;
      });
      print('Error loading summaries: $e');
    }
  }

  Future<void> _selectDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedDate,
      firstDate: DateTime(2020),
      lastDate: DateTime(2030),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: appBrownBorder,
              onPrimary: Colors.white,
              onSurface: Colors.black,
            ),
          ),
          child: child!,
        );
      },
    );

    if (picked != null && picked != selectedDate) {
      setState(() {
        selectedDate = picked;
      });
      _loadWorkerSummaries();
    }
  }

  String _formatDate(DateTime date) {
    return '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year.toString().substring(2)}';
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => homeBloc,
      child: BlocListener<HomeBloc, HomeState>(
        listener: (context, state) {},
        child: Scaffold(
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
                    GestureDetector(
                      onTap: _selectDate,
                      child: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: appWhiteContainer,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Image.asset(
                              'images/calendar.png',
                              height: 20,
                              width: 20,
                            ),
                            SizedBox(width: 6),
                            Text(
                              _formatDate(selectedDate),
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
                    ),
                  ],
                ),
              ),
            ),
          ),
          body: isLoading
              ? Center(child: CircularProgressIndicator(color: appBrownBorder))
              : SingleChildScrollView(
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
        ),
      ),
    );
  }

  Widget topContainer() {
    // Calculate totals from worker summaries
    double totalCarat = 0.0;
    int totalAmount = 0;

    for (var summary in workerSummaries) {
      totalCarat += summary['total_carat'] as double;
      totalAmount += summary['total_amount'] as int;
    }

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
                        totalCarat.toStringAsFixed(2),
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
                        '₹$totalAmount',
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
            _formatDate(selectedDate),
            style: GoogleFonts.lexendDeca(
              fontSize: 14 / Constant.getTextScale(context),
              fontWeight: FontWeight.w600,
              color: appTextGray900Color,
            ),
          ),
          GestureDetector(
            onTap: () async {
              final result = await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      AddTodayWorkDesign(selectedDate: selectedDate),
                ),
              );

              // Reload data if work was added
              if (result == true) {
                _loadWorkerSummaries();
              }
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
                    "Add Today's Work",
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
    if (workerSummaries.isEmpty) {
      return Padding(
        padding: const EdgeInsets.all(32.0),
        child: Center(
          child: Text(
            'No work entries for this date',
            style: GoogleFonts.lexendDeca(
              fontSize: 14 / Constant.getTextScale(context),
              fontWeight: FontWeight.w400,
              color: appTextNeutralGray400Color,
            ),
          ),
        ),
      );
    }

    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: workerSummaries.length,
      itemBuilder: (context, index) {
        final summary = workerSummaries[index];
        final workerName = summary['worker_name'] as String;
        final totalNang = summary['total_nang'] as int;
        final totalCarat = summary['total_carat'] as double;
        final totalAmount = summary['total_amount'] as int;

        return Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
          child: GestureDetector(
            onTap: () async {
              final result = await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => SummaryDetailsDesign(
                    workerId: summary['worker_id'] as int,
                    workerName: summary['worker_name'] as String,
                    selectedDate: selectedDate,
                  ),
                ),
              );
              if (result == true) {
                _loadWorkerSummaries();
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
                          workerName,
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
                                workerId: summary['worker_id'] as int,
                                workerName: summary['worker_name'] as String,
                                selectedDate: selectedDate,
                              ),
                            ),
                          );

                          // Reload data if update was successful
                          if (result == true) {
                            _loadWorkerSummaries();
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
                  const SizedBox(height: 8),
                  Divider(color: appLightGreyDivider, thickness: 1),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Text(
                              totalNang.toString(),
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
                              totalCarat.toStringAsFixed(2),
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
                              '₹$totalAmount',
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
