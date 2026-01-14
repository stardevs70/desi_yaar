import '/account/main_pages/z_gold_card2/z_gold_card2_widget.dart';
import '/account/premium_banners/z_carousel_gold/z_carousel_gold_widget.dart';
import '/account/premium_banners/z_carousel_premium/z_carousel_premium_widget.dart';
import '/account/premium_banners/z_gold_card1/z_gold_card1_widget.dart';
import '/account/premium_banners/z_gold_card3/z_gold_card3_widget.dart';
import '/account/premium_banners/z_premium_card1/z_premium_card1_widget.dart';
import '/account/premium_banners/z_premium_card2/z_premium_card2_widget.dart';
import '/account/premium_banners/z_premium_card3/z_premium_card3_widget.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/custom_code/widgets/index.dart' as custom_widgets;
import 'premium_banner_widget.dart' show PremiumBannerWidget;
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class PremiumBannerModel extends FlutterFlowModel<PremiumBannerWidget> {
  ///  State fields for stateful widgets in this component.

  // State field(s) for PageView widget.
  PageController? pageViewController;

  int get pageViewCurrentIndex => pageViewController != null &&
          pageViewController!.hasClients &&
          pageViewController!.page != null
      ? pageViewController!.page!.round()
      : 0;
  // Model for zCarouselPremium component.
  late ZCarouselPremiumModel zCarouselPremiumModel;
  // Model for zCarouselGold component.
  late ZCarouselGoldModel zCarouselGoldModel;

  @override
  void initState(BuildContext context) {
    zCarouselPremiumModel = createModel(context, () => ZCarouselPremiumModel());
    zCarouselGoldModel = createModel(context, () => ZCarouselGoldModel());
  }

  @override
  void dispose() {
    zCarouselPremiumModel.dispose();
    zCarouselGoldModel.dispose();
  }
}
