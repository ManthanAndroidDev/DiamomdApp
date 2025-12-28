import 'package:diamondapp/Constant/colors.dart';
import 'package:diamondapp/Constant/constants.dart';
import 'package:diamondapp/Design/SummaryDesign/EmployeeSummaryDesign/employeeSummaryDesign.dart';
import 'package:diamondapp/Screens/Summary/summaryBloc.dart';
import 'package:diamondapp/databaseService.dart';
import 'package:diamondapp/Model/WorkerWithTypeModel.dart';
import 'package:diamondapp/Model/DiamodsModel.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';

class Summary extends StatefulWidget {
  const Summary({super.key});

  @override
  State<Summary> createState() => _SummaryState();
}

class _SummaryState extends State<Summary> {
  late SummaryBloc summaryBloc;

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
  List<WorkerWithTypesModel> workers = [];
  List<String> workerNames = ['All Workers'];

  String selectedDiamondType = 'All Types';
  List<DiamondsModel> diamonds = [];
  List<String> diamondNames = ['All Types'];

  @override
  void initState() {
    super.initState();
    summaryBloc = SummaryBloc();
    _loadDropdownData();
  }

  @override
  void dispose() {
    summaryBloc.close();
    super.dispose();
  }

  Future<void> _loadDropdownData() async {
    try {
      final loadedWorkers = await DatabaseService.instance
          .getWorkersWithWorkTypes();
      final loadedDiamonds = await DatabaseService.instance.getDiamonds();

      setState(() {
        workers = loadedWorkers;
        workerNames = ['All Workers', ...loadedWorkers.map((w) => w.name)];

        diamonds = loadedDiamonds;
        diamondNames = ['All Types', ...loadedDiamonds.map((d) => d.name)];
      });

      _loadSummaries();
    } catch (e) {
      print('Error loading dropdown data: $e');
    }
  }

  void _loadSummaries() {
    int monthNumber = months.indexOf(selectedMonth) + 1;

    int? workerId;
    if (selectedWorker != 'All Workers') {
      workerId = workers.firstWhere((w) => w.name == selectedWorker).workerId;
    }

    int? diamondId;
    if (selectedDiamondType != 'All Types') {
      diamondId = diamonds.firstWhere((d) => d.name == selectedDiamondType).id;
    }

    summaryBloc.add(
      LoadWorkerSummariesEvent(
        month: monthNumber,
        year: selectedYear,
        workerId: workerId,
        diamondId: diamondId,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => summaryBloc,
      child: Scaffold(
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
    return BlocBuilder<SummaryBloc, SummaryState>(
      builder: (context, state) {
        if (state is SummaryLoadingState) {
          return Center(
            child: CircularProgressIndicator(color: appBrownBorder),
          );
        }

        if (state is SummaryErrorState) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(32.0),
              child: Text(
                'Error: ${state.error}',
                style: GoogleFonts.lexendDeca(
                  fontSize: 14 / Constant.getTextScale(context),
                  fontWeight: FontWeight.w400,
                  color: Colors.red,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          );
        }

        if (state is SummaryLoadedState) {
          if (state.workerSummaries.isEmpty) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(32.0),
                child: Text(
                  'No work entries found for the selected filters',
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
            itemCount: state.workerSummaries.length,
            itemBuilder: (context, index) {
              final summary = state.workerSummaries[index];

              return Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                child: GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => EmployeeSummaryDesign(
                          workerId: summary['worker_id'] as int,
                          workerName: summary['worker_name'] as String,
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
                                  summary['worker_name'] as String,
                                  style: GoogleFonts.lexendDeca(
                                    fontSize:
                                        14 / Constant.getTextScale(context),
                                    fontWeight: FontWeight.w600,
                                    color: appTextGray900Color,
                                  ),
                                ),
                                Text(
                                  'Month: $selectedMonth $selectedYear',
                                  style: GoogleFonts.lexendDeca(
                                    fontSize:
                                        12 / Constant.getTextScale(context),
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
                                    (summary['total_nang'] as int).toString(),
                                    style: GoogleFonts.lexendDeca(
                                      fontSize:
                                          13 / Constant.getTextScale(context),
                                      fontWeight: FontWeight.w500,
                                      color: appTextGray700Color,
                                    ),
                                  ),
                                  SizedBox(height: 4),
                                  Text(
                                    'Total Nang',
                                    style: GoogleFonts.lexendDeca(
                                      fontSize:
                                          12 / Constant.getTextScale(context),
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
                                    (summary['total_carat'] as double)
                                        .toStringAsFixed(2),
                                    style: GoogleFonts.lexendDeca(
                                      fontSize:
                                          13 / Constant.getTextScale(context),
                                      fontWeight: FontWeight.w500,
                                      color: appTextGray700Color,
                                    ),
                                  ),
                                  SizedBox(height: 4),
                                  Text(
                                    'Total Carat',
                                    style: GoogleFonts.lexendDeca(
                                      fontSize:
                                          12 / Constant.getTextScale(context),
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
                                    '₹${(summary['total_amount'] as double).toStringAsFixed(2)}',
                                    style: GoogleFonts.lexendDeca(
                                      fontSize:
                                          13 / Constant.getTextScale(context),
                                      fontWeight: FontWeight.w500,
                                      color: appTextGray700Color,
                                    ),
                                  ),
                                  SizedBox(height: 4),
                                  Text(
                                    'Total Amount',
                                    style: GoogleFonts.lexendDeca(
                                      fontSize:
                                          12 / Constant.getTextScale(context),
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

        return Container();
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
                _loadSummaries();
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
                _loadSummaries();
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
              items: workerNames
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
                _loadSummaries();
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
              items: diamondNames
                  .map(
                    (diamond) => DropdownMenuItem<String>(
                      value: diamond,
                      child: Text(diamond),
                    ),
                  )
                  .toList(),
              onChanged: (value) {
                setState(() {
                  selectedDiamondType = value!;
                });
                _loadSummaries();
              },
            ),
          ],
        ),
      ),
    );
  }
}
