import 'package:diamondapp/Constant/colors.dart';
import 'package:diamondapp/Constant/constants.dart';
import 'package:diamondapp/Design/MastersDesign/AddCvdCategoryDesign/addCvdCategoryDesign.dart';
import 'package:diamondapp/Design/MastersDesign/EditCvdcategoryDesign/editCvdCategoryDesign.dart';
import 'package:diamondapp/Model/SizeRowModel.dart';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class MastersDesign extends StatefulWidget {
  const MastersDesign({super.key});

  @override
  State<MastersDesign> createState() => _MastersDesignState();
}

class _MastersDesignState extends State<MastersDesign> {
  String typeVg = 'VG';
  String type3ex = '3EX';

  List<String> rows = ['Taliya', 'Pel', 'Mathala', 'Taliya-Pel'];

  bool taliya = false;
  bool pel = false;
  bool mathala = false;
  bool full = false;
  bool taliyaPel = false;

  final TextEditingController workerNameController = TextEditingController();

  @override
  void dispose() {
    workerNameController.dispose();
    super.dispose();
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
                offset: Offset(0, 1),
              ),
            ],
          ),
          child: AppBar(
            automaticallyImplyLeading: false,
            backgroundColor: appPrimaryBlackColor,
            surfaceTintColor: appPrimaryBlackColor,
            centerTitle: true,
            title: Text(
              'Masters',
              style: GoogleFonts.lexendDeca(
                color: appWhiteText,
                fontSize: 16 / Constant.getTextScale(context),
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            sizeSummaryCardForVg(),
            sizeSummaryCardFor3ex(),
            workerMaster(),
          ],
        ),
      ),
    );
  }

  Widget sizeSummaryCardForVg() {
    final List<SizeRowModel> rows = [
      SizeRowModel('0.30-0.49', 195, 82, 107, 384),
      SizeRowModel('0.50-0.99', 174, 73, 96, 343),
      SizeRowModel('1.00-1.49', 152, 65, 84, 301),
      SizeRowModel('1.50-1.99', 147, 63, 81, 291),
      SizeRowModel('2.00-2.99', 137, 58, 75, 270),
      SizeRowModel('3.00-3.99', 132, 55, 72, 259),
      SizeRowModel('4.00-4.99', 126, 53, 70, 249),
      SizeRowModel('5.00 up', 111, 46, 61, 218),
    ];

    return Padding(
      padding: EdgeInsets.fromLTRB(16, 16, 16, 8),
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: appBlueBorder),
        ),
        child: Column(
          children: [
            Row(
              children: [
                Container(
                  height: 32,
                  width: 32,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade100,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: appLightGreyBorder),
                  ),
                  child: Icon(Icons.diamond, size: 18, color: appBrownBorder),
                ),

                const SizedBox(width: 6),

                Expanded(
                  child: Text(
                    'CVD VG',
                    style: GoogleFonts.lexendDeca(
                      fontSize: 13 / Constant.getTextScale(context),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),

                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            EditCvdCategoryDesign(type: typeVg, diamondId: 1),
                      ),
                    );
                  },
                  child: Image.asset(
                    'images/editIcon.png',
                    height: 24,
                    width: 24,
                  ),
                ),
                const SizedBox(width: 8),
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            AddCvdCategoryDesign(type: typeVg, diamondId: 1),
                      ),
                    );
                  },
                  child: Image.asset(
                    'images/addCircle.png',
                    height: 24,
                    width: 24,
                  ),
                ),
              ],
            ),

            const Divider(),

            Container(
              padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
              decoration: BoxDecoration(
                color: appLightGreyContainer,
                borderRadius: BorderRadius.circular(6),
              ),
              child: _tableRow(
                isHeader: true,
                size: 'Size',
                taliya: 'Taliya',
                pel: 'Pel',
                mathala: 'Mathala',
                full: 'Full',
              ),
            ),

            const SizedBox(height: 8),

            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: rows.length,
              separatorBuilder: (_, __) => Divider(color: Colors.grey.shade200),
              itemBuilder: (context, index) {
                final row = rows[index];
                return _tableRow(
                  size: row.size,
                  taliya: row.taliya.toString(),
                  pel: row.pel.toString(),
                  mathala: row.mathala.toString(),
                  full: row.full.toString(),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget sizeSummaryCardFor3ex() {
    final List<SizeRowModel> rows = [
      SizeRowModel('0.30-0.49', 195, 82, 107, 384),
      SizeRowModel('0.50-0.99', 174, 73, 96, 343),
      SizeRowModel('1.00-1.49', 152, 65, 84, 301),
      SizeRowModel('1.50-1.99', 147, 63, 81, 291),
      SizeRowModel('2.00-2.99', 137, 58, 75, 270),
      SizeRowModel('3.00-3.99', 132, 55, 72, 259),
      SizeRowModel('4.00-4.99', 126, 53, 70, 249),
      SizeRowModel('5.00 up', 111, 46, 61, 218),
    ];

    return Padding(
      padding: EdgeInsets.fromLTRB(16, 16, 16, 8),
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: appBlueBorder),
        ),
        child: Column(
          children: [
            Row(
              children: [
                Container(
                  height: 32,
                  width: 32,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade100,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: appLightGreyBorder),
                  ),
                  child: Icon(Icons.diamond, size: 18, color: appBrownBorder),
                ),

                const SizedBox(width: 6),

                Expanded(
                  child: Text(
                    'CVD 3EX',
                    style: GoogleFonts.lexendDeca(
                      fontSize: 13 / Constant.getTextScale(context),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),

                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            EditCvdCategoryDesign(type: type3ex, diamondId: 2),
                      ),
                    );
                  },
                  child: Image.asset(
                    'images/editIcon.png',
                    height: 24,
                    width: 24,
                  ),
                ),
                const SizedBox(width: 8),
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            AddCvdCategoryDesign(type: type3ex, diamondId: 2),
                      ),
                    );
                  },
                  child: Image.asset(
                    'images/addCircle.png',
                    height: 24,
                    width: 24,
                  ),
                ),
              ],
            ),

            const Divider(),

            Container(
              padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
              decoration: BoxDecoration(
                color: appLightGreyContainer,
                borderRadius: BorderRadius.circular(6),
              ),
              child: _tableRow(
                isHeader: true,
                size: 'Size',
                taliya: 'Taliya',
                pel: 'Pel',
                mathala: 'Mathala',
                full: 'Full',
              ),
            ),

            const SizedBox(height: 8),

            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: rows.length,
              separatorBuilder: (_, __) => Divider(color: Colors.grey.shade200),
              itemBuilder: (context, index) {
                final row = rows[index];
                return _tableRow(
                  size: row.size,
                  taliya: row.taliya.toString(),
                  pel: row.pel.toString(),
                  mathala: row.mathala.toString(),
                  full: row.full.toString(),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _tableRow({
    required String size,
    required String taliya,
    required String pel,
    required String mathala,
    required String full,
    bool isHeader = false,
  }) {
    final style = GoogleFonts.lexendDeca(
      fontSize: 12 / Constant.getTextScale(context),
      fontWeight: isHeader ? FontWeight.w600 : FontWeight.w400,
      color: isHeader ? appPrimaryBlackColor : appTextNeutralGray800Color,
    );

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        children: [
          Expanded(flex: 1, child: Text(size, style: style)),
          Expanded(
            child: Text(taliya, textAlign: TextAlign.center, style: style),
          ),
          Expanded(
            child: Text(pel, textAlign: TextAlign.center, style: style),
          ),
          Expanded(
            child: Text(mathala, textAlign: TextAlign.center, style: style),
          ),
          Expanded(
            child: Text(full, textAlign: TextAlign.center, style: style),
          ),
        ],
      ),
    );
  }

  Widget workerMaster() {
    return Padding(
      padding: EdgeInsets.fromLTRB(16, 16, 16, 8),
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: appBlueBorder),
        ),
        child: Column(
          children: [
            Row(
              children: [
                Container(
                  height: 32,
                  width: 32,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade100,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: appLightGreyBorder),
                  ),
                  child: Icon(Icons.group, size: 18, color: appBrownBorder),
                ),

                const SizedBox(width: 6),

                Expanded(
                  child: Text(
                    'Worker Master',
                    style: GoogleFonts.lexendDeca(
                      fontSize: 13 / Constant.getTextScale(context),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),

                GestureDetector(
                  onTap: () {},
                  child: Image.asset(
                    'images/editIcon.png',
                    height: 24,
                    width: 24,
                  ),
                ),
                const SizedBox(width: 8),
                GestureDetector(
                  onTap: () {
                    bottomSheetSection();
                  },
                  child: Image.asset(
                    'images/addCircle.png',
                    height: 24,
                    width: 24,
                  ),
                ),
              ],
            ),
            const Divider(),
            ListView.builder(
              shrinkWrap: true,
              physics: const ScrollPhysics(),
              itemCount: 5,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.fromLTRB(0, 0, 0, 12),
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color: appLightGreyContainer,
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            height: 26,
                            width: 26,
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
                                color: appTextNeutralGray800Color,
                                height: 16,
                                width: 16,
                              ),
                            ),
                          ),

                          const SizedBox(width: 10),

                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Kiran Patel",
                                  style: GoogleFonts.lexendDeca(
                                    fontSize:
                                        14 / Constant.getTextScale(context),
                                    fontWeight: FontWeight.w500,
                                    color: appPrimaryBlackColor,
                                  ),
                                ),

                                const SizedBox(height: 8),

                                Wrap(
                                  spacing: 8,
                                  runSpacing: 8,
                                  children: rows.map((item) {
                                    return Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 8,
                                        vertical: 4,
                                      ),
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        borderRadius: BorderRadius.circular(22),
                                        border: Border.all(
                                          color: Colors.grey.shade300,
                                        ),
                                      ),
                                      child: Text(
                                        item,
                                        style: GoogleFonts.lexendDeca(
                                          fontSize:
                                              11 /
                                              Constant.getTextScale(context),
                                          fontWeight: FontWeight.w400,
                                          color: appTextNeutralGray800Color,
                                        ),
                                      ),
                                    );
                                  }).toList(),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  void bottomSheetSection() {
    final scaffoldContext =
        context; // Capture the context before showModalBottomSheet
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
          ),
          child: Container(
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
            ),
            child: Wrap(
              children: [
                Center(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(0, 12, 0, 0),
                    child: Container(
                      height: 4,
                      width: 40,
                      decoration: BoxDecoration(
                        color: Colors.grey.shade400,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 14),

                SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // NAME
                      Row(
                        children: [
                          Text(
                            'Name',
                            style: GoogleFonts.lexendDeca(
                              color: appTextLightModeAdd01Color,
                              fontSize: 14 / Constant.getTextScale(context),
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          const SizedBox(width: 1),
                          Text(
                            '*',
                            style: GoogleFonts.lexendDeca(
                              color: appTextOrangeColor,
                              fontSize: 14 / Constant.getTextScale(context),
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 5),

                      TextField(
                        controller: workerNameController,
                        decoration: InputDecoration(
                          filled: true,
                          fillColor: appLightGreyAnotherContainer,
                          isDense: true,
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 14,
                          ),
                          hintText: 'Enter Name',
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: BorderSide(color: appGreyAnotherBorder),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: BorderSide(color: appGreyAnotherBorder),
                          ),
                        ),
                      ),

                      const SizedBox(height: 20),

                      // WORKER TYPE
                      Text(
                        "Worker Type",
                        style: GoogleFonts.lexendDeca(
                          color: appTextLightModeAdd01Color,
                          fontSize: 14 / Constant.getTextScale(context),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 12),

                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Column(
                              children: [
                                CheckboxListTile(
                                  value: taliya,
                                  onChanged: (v) => setState(() => taliya = v!),
                                  title: Text(
                                    "Taliya",
                                    style: GoogleFonts.lexendDeca(
                                      fontSize:
                                          14 / Constant.getTextScale(context),
                                      fontWeight: FontWeight.w400,
                                      color: appPrimaryBlackColor,
                                    ),
                                  ),
                                  controlAffinity:
                                      ListTileControlAffinity.leading,
                                  contentPadding: EdgeInsets.zero,
                                  dense: true,
                                ),
                                CheckboxListTile(
                                  value: mathala,
                                  onChanged: (v) =>
                                      setState(() => mathala = v!),
                                  title: Text(
                                    "Mathala",
                                    style: GoogleFonts.lexendDeca(
                                      fontSize:
                                          14 / Constant.getTextScale(context),
                                      fontWeight: FontWeight.w400,
                                      color: appPrimaryBlackColor,
                                    ),
                                  ),
                                  controlAffinity:
                                      ListTileControlAffinity.leading,
                                  contentPadding: EdgeInsets.zero,
                                  dense: true,
                                ),
                                CheckboxListTile(
                                  value: taliyaPel,
                                  onChanged: (v) =>
                                      setState(() => taliyaPel = v!),
                                  title: Text(
                                    "Taliya-Pel",
                                    style: GoogleFonts.lexendDeca(
                                      fontSize:
                                          14 / Constant.getTextScale(context),
                                      fontWeight: FontWeight.w400,
                                      color: appPrimaryBlackColor,
                                    ),
                                  ),
                                  controlAffinity:
                                      ListTileControlAffinity.leading,
                                  contentPadding: EdgeInsets.zero,
                                  dense: true,
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 20),
                          Expanded(
                            child: Column(
                              children: [
                                CheckboxListTile(
                                  value: pel,
                                  onChanged: (v) => setState(() => pel = v!),
                                  title: Text(
                                    "Pel",
                                    style: GoogleFonts.lexendDeca(
                                      fontSize:
                                          14 / Constant.getTextScale(context),
                                      fontWeight: FontWeight.w400,
                                      color: appPrimaryBlackColor,
                                    ),
                                  ),
                                  controlAffinity:
                                      ListTileControlAffinity.leading,
                                  contentPadding: EdgeInsets.zero,
                                  dense: true,
                                ),
                                CheckboxListTile(
                                  value: full,
                                  onChanged: (v) => setState(() => full = v!),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(
                                      4,
                                    ), // 👈 works here
                                  ),
                                  title: Text(
                                    "Full",
                                    style: GoogleFonts.lexendDeca(
                                      fontSize:
                                          14 / Constant.getTextScale(context),
                                      fontWeight: FontWeight.w400,
                                      color: appPrimaryBlackColor,
                                    ),
                                  ),
                                  controlAffinity:
                                      ListTileControlAffinity.leading,
                                  contentPadding: EdgeInsets.zero,
                                  dense: true,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 20),
                    ],
                  ),
                ),

                // SAVE BUTTON
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      onPressed: () {
                        // Validation
                        if (workerNameController.text.trim().isEmpty) {
                          ScaffoldMessenger.of(scaffoldContext).showSnackBar(
                            SnackBar(
                              content: Text('Please enter worker name'),
                              backgroundColor: Colors.red,
                            ),
                          );
                          return;
                        }

                        if (!taliya &&
                            !pel &&
                            !mathala &&
                            !full &&
                            !taliyaPel) {
                          ScaffoldMessenger.of(scaffoldContext).showSnackBar(
                            SnackBar(
                              content: Text(
                                'Please select at least one worker type',
                              ),
                              backgroundColor: Colors.red,
                            ),
                          );
                          return;
                        }

                        // Clear form and close
                        workerNameController.clear();
                        setState(() {
                          taliya = false;
                          pel = false;
                          mathala = false;
                          full = false;
                          taliyaPel = false;
                        });
                        Navigator.pop(context);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFA98B7C),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text(
                        "Save",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
