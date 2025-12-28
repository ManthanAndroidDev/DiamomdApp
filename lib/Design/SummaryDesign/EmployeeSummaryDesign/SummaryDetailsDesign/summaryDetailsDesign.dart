import 'package:diamondapp/Constant/colors.dart';
import 'package:diamondapp/Constant/constants.dart';
import 'package:diamondapp/Design/HomeDesign/EditTodayWorkDesign/editTodayWorkDesign.dart';
import 'package:diamondapp/Model/DailyWorkModel.dart';
import 'package:diamondapp/databaseService.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SummaryDetailsDesign extends StatefulWidget {
  final int workerId;
  final String workerName;
  final DateTime selectedDate;

  const SummaryDetailsDesign({
    super.key,
    required this.workerId,
    required this.workerName,
    required this.selectedDate,
  });

  @override
  State<SummaryDetailsDesign> createState() => _SummaryDetailsDesignState();
}

class _SummaryDetailsDesignState extends State<SummaryDetailsDesign> {
  List<DailyWorkModel> workEntries = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadWorkEntries();
  }

  Future<void> _loadWorkEntries() async {
    setState(() {
      isLoading = true;
    });

    try {
      final dateStr =
          '${widget.selectedDate.year}-${widget.selectedDate.month.toString().padLeft(2, '0')}-${widget.selectedDate.day.toString().padLeft(2, '0')}';

      final entries = await DatabaseService.instance
          .getDailyWorksByWorkerAndDate(widget.workerId, dateStr);

      setState(() {
        workEntries = entries;
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        isLoading = false;
      });
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error loading work entries: ${e.toString()}'),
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
    // Calculate totals
    int totalNang = workEntries.length;
    double totalCarat = 0.0;
    double totalAmount = 0.0;

    for (var entry in workEntries) {
      totalCarat += entry.size;
      totalAmount += entry.price;
    }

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
                offset: Offset(0, 1),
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
              'Summary Details',
              style: GoogleFonts.lexendDeca(
                color: appWhiteText,
                fontSize: 16 / Constant.getTextScale(context),
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ),
      ),
      body: isLoading
          ? Center(child: CircularProgressIndicator(color: appBrownBorder))
          : SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    // Top summary card
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.05),
                            blurRadius: 4,
                            offset: Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Column(
                        children: [
                          // Worker info row
                          Row(
                            children: [
                              Container(
                                height: 48,
                                width: 48,
                                decoration: BoxDecoration(
                                  color: Color(0xFFF5F5F5),
                                  borderRadius: BorderRadius.circular(24),
                                ),
                                child: Icon(
                                  Icons.person_outline,
                                  color: Color(0xFF9E9E9E),
                                  size: 28,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      widget.workerName,
                                      style: GoogleFonts.lexendDeca(
                                        fontSize:
                                            16 / Constant.getTextScale(context),
                                        fontWeight: FontWeight.w600,
                                        color: Color(0xFF1A1A1A),
                                      ),
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      _formatDate(widget.selectedDate),
                                      style: GoogleFonts.lexendDeca(
                                        fontSize:
                                            13 / Constant.getTextScale(context),
                                        fontWeight: FontWeight.w400,
                                        color: Color(0xFF9E9E9E),
                                      ),
                                    ),
                                  ],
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
                                        selectedDate: widget.selectedDate,
                                      ),
                                    ),
                                  );

                                  // Reload data if edit was successful
                                  if (result == true) {
                                    _loadWorkEntries();
                                  }
                                },
                                child: Container(
                                  padding: const EdgeInsets.all(8),
                                  decoration: BoxDecoration(
                                    color: Color(0xFFF5F5F5),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Icon(
                                    Icons.edit_outlined,
                                    size: 20,
                                    color: Color(0xFF1A1A1A),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 16),
                          // Totals row
                          Row(
                            children: [
                              Expanded(
                                child: Column(
                                  children: [
                                    Text(
                                      totalNang.toString(),
                                      style: GoogleFonts.lexendDeca(
                                        fontSize:
                                            20 / Constant.getTextScale(context),
                                        fontWeight: FontWeight.w600,
                                        color: Color(0xFF1A1A1A),
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      'Total Nang',
                                      style: GoogleFonts.lexendDeca(
                                        fontSize:
                                            12 / Constant.getTextScale(context),
                                        fontWeight: FontWeight.w400,
                                        color: Color(0xFF9E9E9E),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Container(
                                height: 40,
                                width: 1,
                                color: Color(0xFFE0E0E0),
                              ),
                              Expanded(
                                child: Column(
                                  children: [
                                    Text(
                                      totalCarat.toStringAsFixed(2),
                                      style: GoogleFonts.lexendDeca(
                                        fontSize:
                                            20 / Constant.getTextScale(context),
                                        fontWeight: FontWeight.w600,
                                        color: Color(0xFF1A1A1A),
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      'Total Carat',
                                      style: GoogleFonts.lexendDeca(
                                        fontSize:
                                            12 / Constant.getTextScale(context),
                                        fontWeight: FontWeight.w400,
                                        color: Color(0xFF9E9E9E),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Container(
                                height: 40,
                                width: 1,
                                color: Color(0xFFE0E0E0),
                              ),
                              Expanded(
                                child: Column(
                                  children: [
                                    Text(
                                      '₹${totalAmount.toStringAsFixed(2)}',
                                      style: GoogleFonts.lexendDeca(
                                        fontSize:
                                            20 / Constant.getTextScale(context),
                                        fontWeight: FontWeight.w600,
                                        color: Color(0xFF1A1A1A),
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      'Total Amount',
                                      style: GoogleFonts.lexendDeca(
                                        fontSize:
                                            12 / Constant.getTextScale(context),
                                        fontWeight: FontWeight.w400,
                                        color: Color(0xFF9E9E9E),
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
                    const SizedBox(height: 16),
                    // Nang cards - dynamic from database
                    if (workEntries.isEmpty)
                      Padding(
                        padding: const EdgeInsets.all(32.0),
                        child: Text(
                          'No work entries found',
                          style: GoogleFonts.lexendDeca(
                            fontSize: 14 / Constant.getTextScale(context),
                            fontWeight: FontWeight.w400,
                            color: Color(0xFF9E9E9E),
                          ),
                        ),
                      )
                    else
                      ...List.generate(workEntries.length, (index) {
                        final work = workEntries[index];
                        return Column(
                          children: [
                            _buildNangCard(
                              'N${index + 1}',
                              work.diamondName,
                              work.worktype,
                              work.size.toStringAsFixed(2),
                            ),
                            if (index < workEntries.length - 1)
                              const SizedBox(height: 12),
                          ],
                        );
                      }),
                  ],
                ),
              ),
            ),
    );
  }

  Widget _buildNangCard(
    String nangNumber,
    String diamondType,
    String workerType,
    String weight,
  ) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Color(0xFFF5F5F5),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            nangNumber,
            style: GoogleFonts.lexendDeca(
              fontSize: 16 / Constant.getTextScale(context),
              fontWeight: FontWeight.w600,
              color: Color(0xFF1A1A1A),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      diamondType,
                      style: GoogleFonts.lexendDeca(
                        fontSize: 14 / Constant.getTextScale(context),
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF1A1A1A),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Diamond Type',
                      style: GoogleFonts.lexendDeca(
                        fontSize: 12 / Constant.getTextScale(context),
                        fontWeight: FontWeight.w400,
                        color: Color(0xFF9E9E9E),
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      workerType,
                      style: GoogleFonts.lexendDeca(
                        fontSize: 14 / Constant.getTextScale(context),
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF1A1A1A),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Worker Type',
                      style: GoogleFonts.lexendDeca(
                        fontSize: 12 / Constant.getTextScale(context),
                        fontWeight: FontWeight.w400,
                        color: Color(0xFF9E9E9E),
                      ),
                    ),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    weight,
                    style: GoogleFonts.lexendDeca(
                      fontSize: 14 / Constant.getTextScale(context),
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF1A1A1A),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Weight',
                    style: GoogleFonts.lexendDeca(
                      fontSize: 12 / Constant.getTextScale(context),
                      fontWeight: FontWeight.w400,
                      color: Color(0xFF9E9E9E),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
