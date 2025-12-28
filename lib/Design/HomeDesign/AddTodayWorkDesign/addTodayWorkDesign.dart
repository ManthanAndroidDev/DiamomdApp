import 'package:diamondapp/Constant/colors.dart';
import 'package:diamondapp/Constant/constants.dart';
import 'package:diamondapp/Model/DailyWorkModel.dart';
import 'package:diamondapp/Model/DiamodsModel.dart';
import 'package:diamondapp/Model/WorkerWithTypeModel.dart';
import 'package:diamondapp/Screens/Home/homeBloc.dart';
import 'package:diamondapp/databaseService.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';

// Model for each Nang entry
class NangEntry {
  int? diamondId;
  String? diamondName;
  String? workType;
  TextEditingController weightController = TextEditingController();
  double? calculatedSize;
  int? calculatedPrice;

  NangEntry();

  void dispose() {
    weightController.dispose();
  }
}

class AddTodayWorkDesign extends StatefulWidget {
  final DateTime selectedDate;

  const AddTodayWorkDesign({super.key, required this.selectedDate});

  @override
  State<AddTodayWorkDesign> createState() => _AddTodayWorkDesignState();
}

class _AddTodayWorkDesignState extends State<AddTodayWorkDesign> {
  late HomeBloc homeBloc;

  // Data from database
  List<WorkerWithTypesModel> workers = [];
  List<DiamondsModel> diamonds = [];

  // Selected values
  int? selectedWorkerId;
  String? selectedWorkerName;
  List<String> availableWorkTypes = []; // Work types for selected worker
  String? selectedWorkType;

  // Multiple Nang entries
  List<NangEntry> nangEntries = [NangEntry()];

  bool isLoading = true;
  bool isSaving = false;

  @override
  void initState() {
    super.initState();
    homeBloc = HomeBloc();
    _loadData();
  }

  @override
  void dispose() {
    for (var entry in nangEntries) {
      entry.dispose();
    }
    super.dispose();
  }

  Future<void> _loadData() async {
    try {
      final loadedWorkers = await DatabaseService.instance
          .getWorkersWithWorkTypes();
      final loadedDiamonds = await DatabaseService.instance.getDiamonds();

      setState(() {
        workers = loadedWorkers;
        diamonds = loadedDiamonds;
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        isLoading = false;
      });
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error loading data: ${e.toString()}'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  void _onWorkerSelected(int? workerId) {
    if (workerId == null) return;

    final selectedWorker = workers.firstWhere((w) => w.workerId == workerId);

    setState(() {
      selectedWorkerId = workerId;
      selectedWorkerName = selectedWorker.name;
      availableWorkTypes = selectedWorker.workTypes;
      // Reset work type if it's not in the new worker's types
      if (selectedWorkType != null &&
          !availableWorkTypes.contains(selectedWorkType)) {
        selectedWorkType = null;
      }
      // Reset all nang work types
      for (var entry in nangEntries) {
        if (entry.workType != null &&
            !availableWorkTypes.contains(entry.workType)) {
          entry.workType = null;
        }
      }
    });
  }

  Future<void> _calculatePriceForNang(int index) async {
    final entry = nangEntries[index];

    if (entry.diamondId == null ||
        entry.workType == null ||
        entry.weightController.text.isEmpty) {
      setState(() {
        entry.calculatedSize = null;
        entry.calculatedPrice = null;
      });
      return;
    }

    final weight = double.tryParse(entry.weightController.text);
    if (weight == null || weight <= 0) {
      setState(() {
        entry.calculatedSize = null;
        entry.calculatedPrice = null;
      });
      return;
    }

    try {
      final sizePrices = await DatabaseService.instance.getSizePricesByDiamond(
        entry.diamondId!,
      );

      if (sizePrices.isEmpty) {
        return;
      }

      for (var sizePrice in sizePrices) {
        if (weight >= sizePrice.fromSize && weight <= sizePrice.toSize) {
          int pricePerCarat = 0;
          switch (entry.workType?.toLowerCase()) {
            case 'taliya':
              pricePerCarat = sizePrice.taliya;
              break;
            case 'pel':
              pricePerCarat = sizePrice.pel;
              break;
            case 'mathala':
              pricePerCarat = sizePrice.mathala;
              break;
            case 'full':
              pricePerCarat = sizePrice.full;
              break;
            default:
              return;
          }

          setState(() {
            entry.calculatedSize = weight;
            entry.calculatedPrice = pricePerCarat;
          });
          return;
        }
      }

      setState(() {
        entry.calculatedSize = null;
        entry.calculatedPrice = null;
      });
    } catch (e) {
      print('Error calculating price: $e');
    }
  }

  void _addMoreNang() {
    setState(() {
      nangEntries.add(NangEntry());
    });
  }

  void _removeNang(int index) {
    if (nangEntries.length > 1) {
      setState(() {
        nangEntries[index].dispose();
        nangEntries.removeAt(index);
      });
    }
  }

  bool _validateForm() {
    if (selectedWorkerId == null) {
      _showError('Please select a worker');
      return false;
    }
    if (selectedWorkType == null) {
      _showError('Please select a work type');
      return false;
    }

    for (int i = 0; i < nangEntries.length; i++) {
      final entry = nangEntries[i];

      if (entry.diamondId == null) {
        _showError('Please select diamond type for Nang ${i + 1}');
        return false;
      }
      if (entry.workType == null) {
        _showError('Please select work type for Nang ${i + 1}');
        return false;
      }
      if (entry.weightController.text.isEmpty) {
        _showError('Please enter weight for Nang ${i + 1}');
        return false;
      }

      final weight = double.tryParse(entry.weightController.text);
      if (weight == null || weight <= 0) {
        _showError('Please enter a valid weight for Nang ${i + 1}');
        return false;
      }

      if (entry.calculatedSize == null || entry.calculatedPrice == null) {
        _showError(
          'Price calculation failed for Nang ${i + 1}. Please check weight and try again.',
        );
        return false;
      }
    }

    return true;
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), backgroundColor: Colors.red),
    );
  }

  Future<void> _saveWork() async {
    if (!_validateForm()) return;

    setState(() {
      isSaving = true;
    });

    try {
      final dateStr =
          '${widget.selectedDate.year}-${widget.selectedDate.month.toString().padLeft(2, '0')}-${widget.selectedDate.day.toString().padLeft(2, '0')}';

      // Save each nang entry
      for (var entry in nangEntries) {
        final work = DailyWorkModel(
          workerId: selectedWorkerId!,
          workerName: selectedWorkerName!,
          date: dateStr,
          diamondId: entry.diamondId!,
          diamondName: entry.diamondName!,
          worktype: entry.workType!,
          size: entry.calculatedSize!,
          price: entry.calculatedPrice!,
        );

        await DatabaseService.instance.insertDailyWork(work);
      }

      if (mounted) {
        _showSuccessPopup();
      }
    } catch (e) {
      setState(() {
        isSaving = false;
      });
      _showError('Error saving work: ${e.toString()}');
    }
  }

  String _formatDate(DateTime date) {
    return '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year.toString().substring(2)}';
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => homeBloc,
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
                "Add Today's Work",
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
            : SafeArea(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: SingleChildScrollView(
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _selectWorkerDropdown(),
                              SizedBox(height: 16),
                              _dateAndWorkType(),
                              SizedBox(height: 24),
                              // Multiple Nang entries
                              ...List.generate(nangEntries.length, (index) {
                                return Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          'Nang ${index + 1}',
                                          style: GoogleFonts.lexendDeca(
                                            fontSize:
                                                16 /
                                                Constant.getTextScale(context),
                                            fontWeight: FontWeight.w600,
                                            color: appTextGray900Color,
                                          ),
                                        ),
                                        if (nangEntries.length > 1)
                                          IconButton(
                                            icon: Icon(
                                              Icons.delete_outline,
                                              color: Colors.red,
                                              size: 20,
                                            ),
                                            onPressed: () => _removeNang(index),
                                            padding: EdgeInsets.zero,
                                            constraints: BoxConstraints(),
                                          ),
                                      ],
                                    ),
                                    SizedBox(height: 12),
                                    _buildNangEntry(index),
                                    SizedBox(height: 16),
                                  ],
                                );
                              }),
                              // Add More Nang button
                              Center(
                                child: GestureDetector(
                                  onTap: _addMoreNang,
                                  child: Container(
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 16,
                                      vertical: 10,
                                    ),
                                    decoration: BoxDecoration(
                                      border: Border.all(
                                        color: appBrownBorder,
                                        width: 1.2,
                                      ),
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Icon(
                                          Icons.add_circle_outline,
                                          color: appBrownBorder,
                                          size: 18,
                                        ),
                                        SizedBox(width: 8),
                                        Text(
                                          'Add More Nang',
                                          style: GoogleFonts.lexendDeca(
                                            fontSize:
                                                14 /
                                                Constant.getTextScale(context),
                                            fontWeight: FontWeight.w600,
                                            color: appBrownBorder,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(height: 16),
                            ],
                          ),
                        ),
                      ),
                    ),
                    _bottomRegisterButton(),
                  ],
                ),
              ),
      ),
    );
  }

  Widget _buildNangEntry(int index) {
    final entry = nangEntries[index];

    return Column(
      children: [
        // Diamond Type Dropdown
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  'Diamond Type',
                  style: GoogleFonts.lexendDeca(
                    color: appTextLightModeAdd01Color,
                    fontSize: 14 / Constant.getTextScale(context),
                    fontWeight: FontWeight.w500,
                  ),
                ),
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
            SizedBox(height: 4),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                color: appLightGreyAnotherContainer,
                border: Border.all(color: appGreyBorder),
                borderRadius: BorderRadius.circular(8),
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<int>(
                  borderRadius: BorderRadius.circular(8),
                  dropdownColor: appWhiteContainer,
                  value: entry.diamondId,
                  hint: Text(
                    "Select",
                    style: GoogleFonts.lexendDeca(
                      fontWeight: FontWeight.w400,
                      fontSize: 14 / Constant.getTextScale(context),
                      color: appTextBlueDarkColor,
                    ),
                  ),
                  isExpanded: true,
                  icon: const Icon(Icons.keyboard_arrow_down),
                  items: diamonds.map((diamond) {
                    return DropdownMenuItem<int>(
                      value: diamond.id,
                      child: Text(
                        diamond.name,
                        style: GoogleFonts.lexendDeca(
                          fontSize: 14 / Constant.getTextScale(context),
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    );
                  }).toList(),
                  onChanged: (value) {
                    setState(() {
                      entry.diamondId = value;
                      entry.diamondName = diamonds
                          .firstWhere((d) => d.id == value)
                          .name;
                    });
                    _calculatePriceForNang(index);
                  },
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: 16),
        // Work Type and Weight
        Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        'Work Type',
                        style: GoogleFonts.lexendDeca(
                          color: appTextLightModeAdd01Color,
                          fontSize: 14 / Constant.getTextScale(context),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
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
                  const SizedBox(height: 6),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    decoration: BoxDecoration(
                      color: appLightGreyAnotherContainer,
                      border: Border.all(color: appGreyBorder),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: DropdownButtonHideUnderline(
                      child: DropdownButton<String>(
                        borderRadius: BorderRadius.circular(8),
                        dropdownColor: appWhiteContainer,
                        value: entry.workType,
                        isExpanded: true,
                        hint: Text(
                          selectedWorkerId == null
                              ? "Select worker first"
                              : availableWorkTypes.isEmpty
                              ? "No work types"
                              : "Select",
                          style: GoogleFonts.lexendDeca(
                            fontWeight: FontWeight.w400,
                            fontSize: 14 / Constant.getTextScale(context),
                            color: appTextBlueDarkColor,
                          ),
                        ),
                        icon: const Icon(Icons.keyboard_arrow_down),
                        items: availableWorkTypes.map((value) {
                          return DropdownMenuItem<String>(
                            value: value,
                            child: Text(
                              value,
                              style: GoogleFonts.lexendDeca(
                                fontSize: 14 / Constant.getTextScale(context),
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          );
                        }).toList(),
                        onChanged: selectedWorkerId == null
                            ? null
                            : (value) {
                                setState(() {
                                  entry.workType = value;
                                });
                                _calculatePriceForNang(index);
                              },
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        'Weight',
                        style: GoogleFonts.lexendDeca(
                          color: appTextLightModeAdd01Color,
                          fontSize: 14 / Constant.getTextScale(context),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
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
                  const SizedBox(height: 6),
                  TextField(
                    controller: entry.weightController,
                    keyboardType: TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    inputFormatters: [
                      FilteringTextInputFormatter.allow(
                        RegExp(r'^\d+\.?\d{0,2}'),
                      ),
                    ],
                    onChanged: (_) => _calculatePriceForNang(index),
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: appLightGreyAnotherContainer,
                      isDense: true,
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 14,
                      ),
                      hintText: 'Enter',
                      hintStyle: GoogleFonts.lexendDeca(
                        color: appTextNeutralGray400Color,
                        fontSize: 14 / Constant.getTextScale(context),
                        fontWeight: FontWeight.w400,
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide(color: appGreyBorder),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide(color: appGreyBorder),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _selectWorkerDropdown() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              'Select Worker',
              style: GoogleFonts.lexendDeca(
                color: appTextLightModeAdd01Color,
                fontSize: 14 / Constant.getTextScale(context),
                fontWeight: FontWeight.w500,
              ),
            ),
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
        SizedBox(height: 4),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            color: appLightGreyAnotherContainer,
            border: Border.all(color: appGreyBorder),
            borderRadius: BorderRadius.circular(8),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<int>(
              borderRadius: BorderRadius.circular(8),
              dropdownColor: appWhiteContainer,
              value: selectedWorkerId,
              hint: Text(
                "Select",
                style: GoogleFonts.lexendDeca(
                  fontWeight: FontWeight.w400,
                  fontSize: 14 / Constant.getTextScale(context),
                  color: appTextBlueDarkColor,
                ),
              ),
              isExpanded: true,
              icon: const Icon(Icons.keyboard_arrow_down),
              items: workers.map((worker) {
                return DropdownMenuItem<int>(
                  value: worker.workerId,
                  child: Text(
                    worker.name,
                    style: GoogleFonts.lexendDeca(
                      fontSize: 14 / Constant.getTextScale(context),
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                );
              }).toList(),
              onChanged: (value) {
                _onWorkerSelected(value);
              },
            ),
          ),
        ),
      ],
    );
  }

  Widget _dateAndWorkType() {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(
                    'Date',
                    style: GoogleFonts.lexendDeca(
                      color: appTextLightModeAdd01Color,
                      fontSize: 14 / Constant.getTextScale(context),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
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
              const SizedBox(height: 6),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 12,
                ),
                decoration: BoxDecoration(
                  color: appLightGreyAnotherContainer,
                  border: Border.all(color: appGreyBorder),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      _formatDate(widget.selectedDate),
                      style: GoogleFonts.lexendDeca(
                        fontSize: 14 / Constant.getTextScale(context),
                        fontWeight: FontWeight.w400,
                        color: appTextLightModeAdd01Color,
                      ),
                    ),
                    Icon(Icons.keyboard_arrow_down, size: 18),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(
                    'Work Type',
                    style: GoogleFonts.lexendDeca(
                      color: appTextLightModeAdd01Color,
                      fontSize: 14 / Constant.getTextScale(context),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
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
              const SizedBox(height: 6),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                decoration: BoxDecoration(
                  color: appLightGreyAnotherContainer,
                  border: Border.all(color: appGreyBorder),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    borderRadius: BorderRadius.circular(8),
                    dropdownColor: appWhiteContainer,
                    value: selectedWorkType,
                    isExpanded: true,
                    hint: Text(
                      selectedWorkerId == null
                          ? "Select worker first"
                          : availableWorkTypes.isEmpty
                          ? "No work types"
                          : "Select",
                      style: GoogleFonts.lexendDeca(
                        fontWeight: FontWeight.w400,
                        fontSize: 14 / Constant.getTextScale(context),
                        color: appTextBlueDarkColor,
                      ),
                    ),
                    icon: const Icon(Icons.keyboard_arrow_down),
                    items: availableWorkTypes.map((value) {
                      return DropdownMenuItem<String>(
                        value: value,
                        child: Text(
                          value,
                          style: GoogleFonts.lexendDeca(
                            fontSize: 14 / Constant.getTextScale(context),
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      );
                    }).toList(),
                    onChanged: selectedWorkerId == null
                        ? null
                        : (value) {
                            setState(() {
                              selectedWorkType = value;
                            });
                          },
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _bottomRegisterButton() {
    return Container(
      decoration: BoxDecoration(
        color: appWhiteContainer,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.10),
            blurRadius: 2,
            spreadRadius: 0,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 16.0, horizontal: 22.0),
        child: GestureDetector(
          onTap: isSaving ? null : _saveWork,
          child: Container(
            width: double.infinity,
            height: MediaQuery.of(context).size.height * 0.06,
            decoration: BoxDecoration(
              color: isSaving ? Colors.grey : appBrownBorder,
              borderRadius: BorderRadius.circular(16),
            ),
            alignment: Alignment.center,
            child: isSaving
                ? CircularProgressIndicator(color: Colors.white)
                : Text(
                    'Save',
                    style: TextStyle(
                      color: appWhiteContainer,
                      fontFamily: "BasisGrotesqueArabicPro",
                      fontSize: 14 / Constant.getTextScale(context),
                      fontWeight: FontWeight.w700,
                    ),
                  ),
          ),
        ),
      ),
    );
  }

  void _showSuccessPopup() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) {
        final navigatorContext = context;

        Future.delayed(const Duration(seconds: 2), () {
          Navigator.of(dialogContext).pop();
          Navigator.of(navigatorContext).pop(true);
        });

        return Dialog(
          backgroundColor: Colors.transparent,
          insetPadding: const EdgeInsets.all(16),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 8,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Image.asset(
                  'images/successImage.png',
                  width: MediaQuery.of(context).size.width * 0.5,
                  height: MediaQuery.of(context).size.height * 0.1,
                ),
                const SizedBox(height: 24),
                Text(
                  "Saved Successfully",
                  style: TextStyle(
                    fontSize: 16 / Constant.getTextScale(context),
                    fontWeight: FontWeight.w500,
                    color: appBlackText,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  "${nangEntries.length} work ${nangEntries.length > 1 ? 'entries' : 'entry'} added successfully.",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 13 / Constant.getTextScale(context),
                    fontWeight: FontWeight.w400,
                    color: appTextNeutralGray400Color,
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
