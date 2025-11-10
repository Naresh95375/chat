import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class WeightSelectionScreen extends StatelessWidget {
  final String? initialWeight;
  final Function(String) onWeightSelected;

  const WeightSelectionScreen({
    Key? key,
    this.initialWeight,
    required this.onWeightSelected,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final List<String> weightOptions = [
      '100 lbs (45 kg)',
      '101 lbs (46 kg)',
      '102 lbs (46 kg)',
      '103 lbs (47 kg)',
      '104 lbs (47 kg)',
      '105 lbs (48 kg)',
      '106 lbs (48 kg)',
      '107 lbs (49 kg)',
      '108 lbs (49 kg)',
      '109 lbs (49 kg)',
      '110 lbs (50 kg)',
      '115 lbs (52 kg)',
      '120 lbs (54 kg)',
      '125 lbs (57 kg)',
      '130 lbs (59 kg)',
      '135 lbs (61 kg)',
      '140 lbs (64 kg)',
      '145 lbs (66 kg)',
      '150 lbs (68 kg)',
      '155 lbs (70 kg)',
      '160 lbs (73 kg)',
      '165 lbs (75 kg)',
      '170 lbs (77 kg)',
      '175 lbs (79 kg)',
      '180 lbs (82 kg)',
      '185 lbs (84 kg)',
      '190 lbs (86 kg)',
      '195 lbs (88 kg)',
      '200 lbs (91 kg)',
    ];

    int selectedIndex = weightOptions.indexWhere(
      (weight) => weight == initialWeight,
    );
    selectedIndex = selectedIndex == -1 ? 15 : selectedIndex;

    // Local variable to track current selection
    String currentSelectedWeight = weightOptions[selectedIndex];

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
          'Select Weight',
          style: GoogleFonts.poppins(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        trailing: CupertinoButton(
          padding: EdgeInsets.zero,
          onPressed: () {
            onWeightSelected(currentSelectedWeight);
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
        child: _buildWeightPicker(context, weightOptions, selectedIndex, (
          String newWeight,
        ) {
          currentSelectedWeight = newWeight;
        }),
      ),
    );
  }

  Widget _buildWeightPicker(
    BuildContext context,
    List<String> weightOptions,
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
                  onSelectionChanged(weightOptions[index]);
                },
                selectionOverlay: CupertinoPickerDefaultSelectionOverlay(
                  background: Colors.transparent,
                ),
                children: weightOptions.map((String weight) {
                  return Container(
                    height: 50,
                    alignment: Alignment.center,
                    child: Text(
                      weight,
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
