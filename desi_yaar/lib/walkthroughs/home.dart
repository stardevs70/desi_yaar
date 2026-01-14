import 'package:flutter/material.dart';
import 'package:tutorial_coach_mark/tutorial_coach_mark.dart';

import '/walkthrough/z_home_tour2/z_home_tour2_widget.dart';
import '/walkthrough/z_home_tour3/z_home_tour3_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';

// Focus widget keys for this walkthrough
final containerMfgvjkl6 = GlobalKey();
final iconButton0nhh7vni = GlobalKey();

/// Home
///
///
List<TargetFocus> createWalkthroughTargets(BuildContext context) => [
      /// Step 1
      TargetFocus(
        keyTarget: containerMfgvjkl6,
        enableOverlayTab: true,
        alignSkip: Alignment.bottomRight,
        shape: ShapeLightFocus.Circle,
        color: Color(0xC3000000),
        contents: [
          TargetContent(
            align: ContentAlign.bottom,
            builder: (context, __) => ZHomeTour2Widget(),
          ),
        ],
      ),

      /// Step 2
      TargetFocus(
        keyTarget: iconButton0nhh7vni,
        enableOverlayTab: true,
        alignSkip: Alignment.bottomRight,
        shape: ShapeLightFocus.Circle,
        color: Color(0xC3000000),
        contents: [
          TargetContent(
            align: ContentAlign.bottom,
            builder: (context, __) => ZHomeTour3Widget(),
          ),
        ],
      ),
    ];
