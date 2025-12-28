import 'package:diamondapp/Constant/colors.dart';
import 'package:diamondapp/Constant/constants.dart';
import 'package:diamondapp/Design/MastersDesign/AddCvdCategoryDesign/addCvdCategoryDesign.dart';
import 'package:diamondapp/Design/MastersDesign/EditCvdcategoryDesign/editCvdCategoryDesign.dart';
import 'package:diamondapp/Model/DiamodsModel.dart';
import 'package:diamondapp/Model/SizePriceModel.dart';
import 'package:diamondapp/Model/WorkerWithTypeModel.dart';
import 'package:diamondapp/Screens/Master/masterBloc.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class Masters extends StatefulWidget {
  const Masters({super.key});

  @override
  State<Masters> createState() => _MastersState();
}

class _MastersState extends State<Masters> {
  bool isLoading = false;

  List<String> rows = ['Taliya', 'Pel', 'Mathala', 'Full', 'Taliya-Pel'];

  bool taliya = false;
  bool pel = false;
  bool mathala = false;
  bool full = false;
  bool taliyaPel = false;

  List<String> getSelectedWorkTypes() {
    final List<String> types = [];

    if (taliya) types.add('Taliya');
    if (pel) types.add('Pel');
    if (mathala) types.add('Mathala');
    if (full) types.add('Full');
    if (taliyaPel) types.add('Taliya-Pel');

    return types;
  }

  MasterBloc masterBloc = MasterBloc();

  List<DiamondsModel> diamonds = [];
  List<WorkerWithTypesModel> workers = [];
  Map<int, List<SizePriceModel>> sizePricesMap = {};

  TextEditingController nameController = TextEditingController();

  @override
  void initState() {
    super.initState();
    masterBloc.add(MasterLoadEvent());
  }

  void _loadSizePrices() {
    for (var diamond in diamonds) {
      masterBloc.add(MasterLoadSizePricesEvent(diamond.id));
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => masterBloc,
      child: BlocListener<MasterBloc, MasterState>(
        listener: (context, state) {
          if (state is MasterLoadingState) {
            setState(() {
              isLoading = true;
            });
          }

          if (state is MasterLoadedState) {
            setState(() {
              isLoading = false;
              diamonds = state.diamonds;
              workers = state.workers;
            });
            _loadSizePrices();
          }

          if (state is MasterSubmitSuccessState) {
            setState(() {
              isLoading = false;
            });
            Navigator.pop(context);
            masterBloc.add(MasterLoadEvent());
          }

          if (state is MasterSizePricesLoadedState) {
            setState(() {
              isLoading = false;
              sizePricesMap[state.diamondId] = state.sizePrices;
            });
          }
        },
        child: BlocBuilder<MasterBloc, MasterState>(
          builder: (context, state) {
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
                  children: [sizeSummaryCardForVg(), workerMaster()],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget sizeSummaryCardForVg() {
    return Padding(
      padding: EdgeInsets.fromLTRB(16, 16, 16, 16),
      child: isLoading
          ? Center(
              child: CircularProgressIndicator(color: appPrimaryBlackColor),
            )
          : ListView.builder(
              shrinkWrap: true,
              physics: const ScrollPhysics(),
              itemCount: diamonds.length,
              itemBuilder: (context, index) {
                final diamond = diamonds[index];
                final sizePrices = sizePricesMap[diamond.id] ?? [];

                return Padding(
                  padding: const EdgeInsets.fromLTRB(0, 0, 0, 16),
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
                              child: Icon(
                                Icons.diamond,
                                size: 18,
                                color: appBrownBorder,
                              ),
                            ),

                            const SizedBox(width: 6),

                            Expanded(
                              child: Text(
                                diamond.name,
                                style: GoogleFonts.lexendDeca(
                                  fontSize: 13 / Constant.getTextScale(context),
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),

                            GestureDetector(
                              onTap: () async {
                                await Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => EditCvdCategoryDesign(
                                      type: diamond.name,
                                      diamondId: diamond.id,
                                    ),
                                  ),
                                );
                                // Reload data after returning from Edit screen
                                masterBloc.add(MasterLoadEvent());
                              },
                              child: Image.asset(
                                'images/editIcon.png',
                                height: 24,
                                width: 24,
                              ),
                            ),
                            const SizedBox(width: 8),
                            GestureDetector(
                              onTap: () async {
                                await Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => AddCvdCategoryDesign(
                                      type: diamond.name,
                                      diamondId: diamond.id,
                                    ),
                                  ),
                                );
                                // Reload data after returning from Add screen
                                masterBloc.add(MasterLoadEvent());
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
                          padding: const EdgeInsets.symmetric(
                            vertical: 4,
                            horizontal: 8,
                          ),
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

                        sizePrices.isEmpty
                            ? Padding(
                                padding: const EdgeInsets.all(16.0),
                                child: Text(
                                  'No size prices added yet',
                                  style: GoogleFonts.lexendDeca(
                                    fontSize:
                                        12 / Constant.getTextScale(context),
                                    fontWeight: FontWeight.w400,
                                    color: appTextNeutralGray400Color,
                                  ),
                                ),
                              )
                            : ListView.separated(
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                itemCount: sizePrices.length,
                                separatorBuilder: (_, __) =>
                                    Divider(color: Colors.grey.shade200),
                                itemBuilder: (context, priceIndex) {
                                  final price = sizePrices[priceIndex];
                                  return _tableRow(
                                    size: price.getSizeRange(),
                                    taliya: price.taliya.toString(),
                                    pel: price.pel.toString(),
                                    mathala: price.mathala.toString(),
                                    full: price.full.toString(),
                                  );
                                },
                              ),
                      ],
                    ),
                  ),
                );
              },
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
              itemCount: workers.length,
              itemBuilder: (context, index) {
                final worker = workers[index];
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
                                  worker.name,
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
                                  children: rows
                                      .where(
                                        (item) =>
                                            worker.workTypes.contains(item),
                                      )
                                      .map((item) {
                                        return Container(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 8,
                                            vertical: 4,
                                          ),
                                          decoration: BoxDecoration(
                                            color: Colors.white,
                                            borderRadius: BorderRadius.circular(
                                              22,
                                            ),
                                            border: Border.all(
                                              color: Colors.grey.shade300,
                                            ),
                                          ),
                                          child: Text(
                                            item,
                                            style: GoogleFonts.lexendDeca(
                                              fontSize:
                                                  11 /
                                                  Constant.getTextScale(
                                                    context,
                                                  ),
                                              fontWeight: FontWeight.w400,
                                              color: appTextNeutralGray800Color,
                                            ),
                                          ),
                                        );
                                      })
                                      .toList(),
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
    // Reset form state before showing modal
    nameController.clear();
    setState(() {
      taliya = false;
      pel = false;
      mathala = false;
      full = false;
      taliyaPel = false;
    });

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setModalState) {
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
                    const SizedBox(height: 12),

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
                            controller: nameController,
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
                                borderSide: BorderSide(
                                  color: appGreyAnotherBorder,
                                ),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                                borderSide: BorderSide(
                                  color: appGreyAnotherBorder,
                                ),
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
                                      onChanged: (v) {
                                        setModalState(() => taliya = v!);
                                      },
                                      title: Text(
                                        "Taliya",
                                        style: GoogleFonts.lexendDeca(
                                          fontSize:
                                              14 /
                                              Constant.getTextScale(context),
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
                                      activeColor: appPrimaryBlackColor,
                                      checkColor: appWhiteText,
                                      onChanged: (v) {
                                        setModalState(() => mathala = v!);
                                      },
                                      title: Text(
                                        "Mathala",
                                        style: GoogleFonts.lexendDeca(
                                          fontSize:
                                              14 /
                                              Constant.getTextScale(context),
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
                                      onChanged: (v) {
                                        setModalState(() => taliyaPel = v!);
                                      },
                                      title: Text(
                                        "Taliya-Pel",
                                        style: GoogleFonts.lexendDeca(
                                          fontSize:
                                              14 /
                                              Constant.getTextScale(context),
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
                                      onChanged: (v) {
                                        setModalState(() => pel = v!);
                                      },
                                      title: Text(
                                        "Pel",
                                        style: GoogleFonts.lexendDeca(
                                          fontSize:
                                              14 /
                                              Constant.getTextScale(context),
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
                                      onChanged: (v) {
                                        setModalState(() => full = v!);
                                      },
                                      title: Text(
                                        "Full",
                                        style: GoogleFonts.lexendDeca(
                                          fontSize:
                                              14 /
                                              Constant.getTextScale(context),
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

                    Padding(
                      padding: const EdgeInsets.all(16),
                      child: SizedBox(
                        width: double.infinity,
                        height: 50,
                        child: ElevatedButton(
                          onPressed: () {
                            final name = nameController.text.trim();
                            final workTypes = getSelectedWorkTypes();

                            if (name.isEmpty || workTypes.isEmpty) return;

                            masterBloc.add(MasterSubmitEvent(name, workTypes));
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFFA98B7C),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: Text(
                            "Save",
                            style: TextStyle(
                              fontSize: 16 / Constant.getTextScale(context),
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
      },
    );
  }
}
