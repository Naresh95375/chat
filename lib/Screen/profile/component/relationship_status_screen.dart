import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class RelationshipStatusScreen extends StatelessWidget {
  final String? initialStatus;
  final Function(String) onStatusSelected;

  const RelationshipStatusScreen({
    Key? key,
    this.initialStatus,
    required this.onStatusSelected,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final List<String> statusOptions = [
      'Unset',
      'Single',
      'Dating',
      'In a relationship',
      'Partnered',
      'Engaged',
      'Married',
    ];

    int selectedIndex = statusOptions.indexWhere(
      (status) => status == initialStatus,
    );
    selectedIndex = selectedIndex == -1 ? 0 : selectedIndex;

    // Local variable to track current selection
    String currentSelectedStatus = statusOptions[selectedIndex];

    return CupertinoPageScaffold(
      backgroundColor: Colors.black,
      navigationBar: CupertinoNavigationBar(
        backgroundColor: Colors.black,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: const Icon(
            Icons.arrow_back_ios,
            size: 20,
            color: Colors.white,
          ), // FIXED: Added missing closing parenthesis
        ),
        middle: Text(
          'Relationship Status',
          style: GoogleFonts.poppins(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        trailing: CupertinoButton(
          padding: EdgeInsets.zero,
          onPressed: () {
            // Done button press पर final value pass करें
            onStatusSelected(currentSelectedStatus);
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
        child: _buildRelationshipStatusPicker(
          context,
          statusOptions,
          selectedIndex,
          (String newStatus) {
            // Real-time selection update
            currentSelectedStatus = newStatus;
          },
        ),
      ),
    );
  }

  Widget _buildRelationshipStatusPicker(
    BuildContext context,
    List<String> statusOptions,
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
                  onSelectionChanged(statusOptions[index]);
                },
                selectionOverlay: CupertinoPickerDefaultSelectionOverlay(
                  background: Colors.transparent,
                ),
                children: statusOptions.map((String status) {
                  return Container(
                    height: 50,
                    alignment: Alignment.center,
                    child: Text(
                      status,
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
