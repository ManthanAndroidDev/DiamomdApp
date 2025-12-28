import 'package:diamondapp/Constant/colors.dart';
import 'package:diamondapp/Constant/constants.dart';
import 'package:diamondapp/Model/SizePriceModel.dart';
import 'package:diamondapp/Screens/Master/masterBloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';

class AddCvdCategoryDesign extends StatefulWidget {
  final String type;
  final int diamondId;

  const AddCvdCategoryDesign({
    super.key,
    required this.type,
    required this.diamondId,
  });

  @override
  State<AddCvdCategoryDesign> createState() => _AddCvdCategoryDesignState();
}

class _AddCvdCategoryDesignState extends State<AddCvdCategoryDesign> {
  final List<SizePriceEntry> _entries = [SizePriceEntry()];
  late MasterBloc masterBloc;

  @override
  void initState() {
    super.initState();
    masterBloc = MasterBloc();
  }

  @override
  void dispose() {
    for (var entry in _entries) {
      entry.dispose();
    }
    super.dispose();
  }

  void _addMoreEntry() {
    setState(() {
      _entries.add(SizePriceEntry());
    });
  }

  void _removeEntry(int index) {
    if (_entries.length > 1) {
      setState(() {
        _entries[index].dispose();
        _entries.removeAt(index);
      });
    }
  }

  bool _validateForm() {
    for (var entry in _entries) {
      if (!entry.isValid()) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Please fill all fields correctly'),
            backgroundColor: Colors.red,
          ),
        );
        return false;
      }
    }
    return true;
  }

  void _saveData() {
    if (!_validateForm()) return;

    final prices = _entries
        .map((entry) => entry.toModel(widget.diamondId))
        .toList();
    masterBloc.add(MasterSaveSizePricesEvent(widget.diamondId, prices));
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => masterBloc,
      child: BlocListener<MasterBloc, MasterState>(
        listener: (context, state) {
          if (state is MasterSizePricesSavedState) {
            successPopup();
          } else if (state is MasterSubmitErrorState) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: Colors.red,
              ),
            );
          }
        },
        child: BlocBuilder<MasterBloc, MasterState>(
          builder: (context, state) {
            final isLoading = state is MasterLoadingState;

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
                      'Add CVD ${widget.type}',
                      style: GoogleFonts.lexendDeca(
                        color: appWhiteText,
                        fontSize: 16 / Constant.getTextScale(context),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
              ),
              body: SafeArea(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: SingleChildScrollView(
                        child: Column(
                          children: [
                            ListView.builder(
                              shrinkWrap: true,
                              physics: NeverScrollableScrollPhysics(),
                              itemCount: _entries.length,
                              itemBuilder: (context, index) {
                                return Column(
                                  children: [
                                    if (index > 0)
                                      Padding(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 16,
                                          vertical: 8,
                                        ),
                                        child: Row(
                                          children: [
                                            Expanded(child: Divider()),
                                            Padding(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                    horizontal: 8,
                                                  ),
                                              child: Text(
                                                'Entry ${index + 1}',
                                                style: GoogleFonts.lexendDeca(
                                                  fontSize:
                                                      12 /
                                                      Constant.getTextScale(
                                                        context,
                                                      ),
                                                  fontWeight: FontWeight.w500,
                                                  color:
                                                      appTextNeutralGray400Color,
                                                ),
                                              ),
                                            ),
                                            if (_entries.length > 1)
                                              IconButton(
                                                icon: Icon(
                                                  Icons.delete_outline,
                                                  color: Colors.red,
                                                  size: 20,
                                                ),
                                                onPressed: () =>
                                                    _removeEntry(index),
                                              ),
                                            Expanded(child: Divider()),
                                          ],
                                        ),
                                      ),
                                    sizeField(context, _entries[index]),
                                    taliyaPel(context, _entries[index]),
                                    mathalaFull(context, _entries[index]),
                                  ],
                                );
                              },
                            ),
                            const SizedBox(height: 24),
                            Center(
                              child: GestureDetector(
                                onTap: _addMoreEntry,
                                child: Image.asset(
                                  'images/addmore.png',
                                  height: 40,
                                  width: 134,
                                ),
                              ),
                            ),
                            const SizedBox(height: 30),
                          ],
                        ),
                      ),
                    ),
                    bottomRegisterButton(isLoading),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget sizeField(BuildContext context, SizePriceEntry entry) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      'Size',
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
                  controller: entry.fromSizeController,
                  keyboardType: TextInputType.numberWithOptions(decimal: true),
                  inputFormatters: [
                    FilteringTextInputFormatter.allow(
                      RegExp(r'^\d+\.?\d{0,2}'),
                    ),
                  ],
                  decoration: InputDecoration(
                    hintText: 'From',
                    filled: true,
                    fillColor: appLightGreyAnotherContainer,
                    isDense: true,
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 14,
                    ),
                    hintStyle: GoogleFonts.lexendDeca(
                      color: appTextNeutralGray400Color,
                      fontSize: 14 / Constant.getTextScale(context),
                      fontWeight: FontWeight.w400,
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide(
                        color: appGreyAnotherBorder,
                        width: 1,
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide(
                        color: appGreyAnotherBorder,
                        width: 1,
                      ),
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
                      'To',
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
                  controller: entry.toSizeController,
                  keyboardType: TextInputType.numberWithOptions(decimal: true),
                  inputFormatters: [
                    FilteringTextInputFormatter.allow(
                      RegExp(r'^\d+\.?\d{0,2}'),
                    ),
                  ],
                  decoration: InputDecoration(
                    hintText: 'To',
                    filled: true,
                    fillColor: appLightGreyAnotherContainer,
                    isDense: true,
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 14,
                    ),
                    hintStyle: GoogleFonts.lexendDeca(
                      color: appTextNeutralGray400Color,
                      fontSize: 14 / Constant.getTextScale(context),
                      fontWeight: FontWeight.w400,
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide(
                        color: appGreyAnotherBorder,
                        width: 1,
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide(
                        color: appGreyAnotherBorder,
                        width: 1,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget taliyaPel(BuildContext context, SizePriceEntry entry) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
      child: Row(
        children: [
          Expanded(
            child: _priceField(context, 'Taliya', entry.taliyaController),
          ),
          const SizedBox(width: 12),
          Expanded(child: _priceField(context, 'Pel', entry.pelController)),
        ],
      ),
    );
  }

  Widget mathalaFull(BuildContext context, SizePriceEntry entry) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
      child: Row(
        children: [
          Expanded(
            child: _priceField(context, 'Mathala', entry.mathalaController),
          ),
          const SizedBox(width: 12),
          Expanded(child: _priceField(context, 'Full', entry.fullController)),
        ],
      ),
    );
  }

  Widget _priceField(
    BuildContext context,
    String label,
    TextEditingController controller,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              label,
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
          controller: controller,
          keyboardType: TextInputType.number,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          decoration: InputDecoration(
            filled: true,
            fillColor: appLightGreyAnotherContainer,
            isDense: true,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 14,
            ),
            prefixIcon: Padding(
              padding: const EdgeInsets.only(left: 12, right: 8),
              child: Text(
                '₹',
                style: GoogleFonts.poppins(
                  fontSize: 14 / Constant.getTextScale(context),
                  fontWeight: FontWeight.w400,
                  color: appTextGray900Color,
                ),
              ),
            ),
            prefixIconConstraints: const BoxConstraints(
              minWidth: 0,
              minHeight: 0,
            ),
            hintStyle: GoogleFonts.lexendDeca(
              color: appTextNeutralGray400Color,
              fontSize: 14 / Constant.getTextScale(context),
              fontWeight: FontWeight.w400,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide(color: appGreyAnotherBorder, width: 1),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide(color: appGreyAnotherBorder, width: 1),
            ),
          ),
        ),
      ],
    );
  }

  Widget bottomRegisterButton(bool isLoading) {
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
        child: Column(
          children: [
            GestureDetector(
              onTap: isLoading ? null : _saveData,
              child: Container(
                width: double.infinity,
                height: MediaQuery.of(context).size.height * 0.06,
                decoration: BoxDecoration(
                  color: isLoading ? Colors.grey : appBrownBorder,
                  borderRadius: BorderRadius.circular(16),
                ),
                alignment: Alignment.center,
                child: isLoading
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
          ],
        ),
      ),
    );
  }

  void successPopup() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) {
        // Store the navigator context before async operation
        final navigatorContext = context;

        Future.delayed(const Duration(seconds: 2), () {
          // Close the dialog first
          Navigator.of(dialogContext).pop();
          // Then pop back to Masters screen with success flag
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
                  "CVD ${widget.type} has been added successfully.",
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

/// Helper class to manage a single size price entry
class SizePriceEntry {
  final TextEditingController fromSizeController = TextEditingController();
  final TextEditingController toSizeController = TextEditingController();
  final TextEditingController taliyaController = TextEditingController();
  final TextEditingController pelController = TextEditingController();
  final TextEditingController mathalaController = TextEditingController();
  final TextEditingController fullController = TextEditingController();

  bool isValid() {
    if (fromSizeController.text.isEmpty ||
        toSizeController.text.isEmpty ||
        taliyaController.text.isEmpty ||
        pelController.text.isEmpty ||
        mathalaController.text.isEmpty ||
        fullController.text.isEmpty) {
      return false;
    }

    final fromSize = double.tryParse(fromSizeController.text);
    final toSize = double.tryParse(toSizeController.text);

    if (fromSize == null || toSize == null || fromSize >= toSize) {
      return false;
    }

    return true;
  }

  SizePriceModel toModel(int diamondId) {
    return SizePriceModel(
      diamondId: diamondId,
      fromSize: double.parse(fromSizeController.text),
      toSize: double.parse(toSizeController.text),
      taliya: int.parse(taliyaController.text),
      pel: int.parse(pelController.text),
      mathala: int.parse(mathalaController.text),
      full: int.parse(fullController.text),
    );
  }

  void dispose() {
    fromSizeController.dispose();
    toSizeController.dispose();
    taliyaController.dispose();
    pelController.dispose();
    mathalaController.dispose();
    fullController.dispose();
  }
}
