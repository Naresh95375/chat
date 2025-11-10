import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class BodyHairSelectionScreen extends StatelessWidget {
  final String? initialBodyHair;
  final Function(String) onBodyHairSelected;

  const BodyHairSelectionScreen({
    Key? key,
    this.initialBodyHair,
    required this.onBodyHairSelected,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final List<String> bodyHairOptions = [
      'Not set',
      'Hairless',
      'Shaved',
      'Trimmed',
      'Light',
      'Medium',
      'Heavy',
      'Very Heavy',
    ];

    int selectedIndex = bodyHairOptions.indexWhere(
      (hair) => hair == initialBodyHair,
    );
    selectedIndex = selectedIndex == -1 ? 0 : selectedIndex;

    // Local variable to track current selection
    String currentSelectedBodyHair = bodyHairOptions[selectedIndex];

    return CupertinoPageScaffold(
      backgroundColor: Colors.black,
      navigationBar: CupertinoNavigationBar(
        backgroundColor: Colors.black,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: const Icon(Icons.arrow_back_ios, size: 20, color: Colors.white),
        ),
        middle: Text(
          'Select Body Hair',
          style: GoogleFonts.poppins(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        trailing: CupertinoButton(
          padding: EdgeInsets.zero,
          onPressed: () {
            onBodyHairSelected(currentSelectedBodyHair);
            Navigator.pop(context);
          },
          child: Text(
            'Save',
            style: GoogleFonts.poppins(
              color: const Color(0xff9457EB),
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
      child: SafeArea(
        child: _buildBodyHairPicker(context, bodyHairOptions, selectedIndex, (
          String newBodyHair,
        ) {
          currentSelectedBodyHair = newBodyHair;
        }),
      ),
    );
  }

  Widget _buildBodyHairPicker(
    BuildContext context,
    List<String> bodyHairOptions,
    int initialIndex,
    Function(String) onSelectionChanged,
  ) {
    return Column(
      children: [
        Expanded(
          child: Align(
            alignment: Alignment.topCenter,
            child: Container(
              height: 300,
              child: CupertinoPicker(
                backgroundColor: Colors.black,
                itemExtent: 50,
                scrollController: FixedExtentScrollController(
                  initialItem: initialIndex,
                ),
                onSelectedItemChanged: (int index) {
                  onSelectionChanged(bodyHairOptions[index]);
                },
                selectionOverlay: CupertinoPickerDefaultSelectionOverlay(
                  background: Colors.transparent,
                ),
                children: bodyHairOptions.map((String hair) {
                  return Container(
                    height: 50,
                    alignment: Alignment.center,
                    child: Text(
                      hair,
                      style: GoogleFonts.poppins(
                        fontSize: 20,
                        color: Colors.white,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
          ),
        ),
        const SizedBox(height: 100),
      ],
    );
  }
}
