// Automatic FlutterFlow imports
import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import '/actions/actions.dart' as action_blocks;
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom widgets
import 'package:flutter/material.dart';
// Begin custom widget code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'package:cloud_firestore/cloud_firestore.dart';
import '/auth/firebase_auth/auth_util.dart'; // For currentUserReference

class AgeRangePicker extends StatefulWidget {
  const AgeRangePicker({
    Key? key,
    this.width,
    this.height,
  }) : super(key: key);

  /// The width the canvas will reserve.
  final double? width;

  /// The height the canvas will reserve.
  final double? height;

  @override
  _AgeRangePickerState createState() => _AgeRangePickerState();
}

class _AgeRangePickerState extends State<AgeRangePicker> {
  static const int _minAge = 18;
  static const int _maxAge = 70;

  /// The currently selected range.
  RangeValues _currentRange =
      RangeValues(_minAge.toDouble(), _maxAge.toDouble());

  @override
  void initState() {
    super.initState();
    _loadCurrentAgeRange();
  }

  /// Load the current age range from Firestore
  Future<void> _loadCurrentAgeRange() async {
    try {
      // Get current user's document reference
      final userRef = currentUserReference;
      if (userRef == null) return;

      // Fetch the user document
      final userDoc = await userRef.get();
      if (userDoc.exists) {
        final data = userDoc.data() as Map<String, dynamic>?;
        if (data != null) {
          final minAge = data['minAge'] as int? ?? _minAge;
          final maxAge = data['maxAge'] as int? ?? _maxAge;

          setState(() {
            _currentRange = RangeValues(minAge.toDouble(), maxAge.toDouble());
          });

          // Also update AppState if you're using it elsewhere
          FFAppState().update(() {
            FFAppState().minAge = minAge;
            FFAppState().maxAge = maxAge;
          });
        }
      }
    } catch (e) {
      print('Error loading age range: $e');
    }
  }

  /// Save the age range to Firestore
  Future<void> _saveAgeRange(int minAge, int maxAge) async {
    try {
      // Get current user's document reference
      final userRef = currentUserReference;
      if (userRef == null) {
        print('User not logged in');
        return;
      }

      // Update the user document in Firestore
      await userRef.update({
        'minAge': minAge,
        'maxAge': maxAge,
      });

      print('Age range saved successfully: $minAge - $maxAge');
    } catch (e) {
      print('Error saving age range: $e');
      // Optionally show a snackbar or error message to the user
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to save age range: $e')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final int start = _currentRange.start.toInt();
    final int end = _currentRange.end.toInt();

    return SizedBox(
      width: widget.width,
      height: widget.height,
      child: Column(
        children: [
          // Label row
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Age',
                    style:
                        TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
                Text('$start–$end',
                    style:
                        TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
              ],
            ),
          ),
          const SizedBox(height: 8),
          // The range slider
          Expanded(
            child: SliderTheme(
              data: SliderTheme.of(context).copyWith(
                activeTrackColor: Colors.black,
                inactiveTrackColor: const Color(0xFFE0E0E0),
                trackHeight: 4,
                thumbColor: Colors.black,
                overlayColor: Colors.black26,
                rangeThumbShape:
                    const RoundRangeSliderThumbShape(enabledThumbRadius: 10),
                rangeTrackShape: const RoundedRectRangeSliderTrackShape(),
              ),
              child: RangeSlider(
                min: _minAge.toDouble(),
                max: _maxAge.toDouble(),
                values: _currentRange,
                labels: RangeLabels('$start', '$end'),
                onChanged: (RangeValues newRange) {
                  setState(() => _currentRange = newRange);

                  // Update AppState (optional - if you need it elsewhere)
                  FFAppState().update(() {
                    FFAppState().minAge = newRange.start.toInt();
                    FFAppState().maxAge = newRange.end.toInt();
                  });
                },
                // Save to Firestore when user releases the slider
                onChangeEnd: (RangeValues newRange) {
                  _saveAgeRange(
                    newRange.start.toInt(),
                    newRange.end.toInt(),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
