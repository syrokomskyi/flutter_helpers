import 'package:collection/collection.dart' show IterableExtension;
import 'package:flutter/animation.dart';

extension CurveExtension on Curve {
  static const curveList = <String, Curve>{
    'bounceIn': Curves.bounceIn,
    'bounceInOut': Curves.bounceInOut,
    'bounceOut': Curves.bounceOut,
    'decelerate': Curves.decelerate,
    'ease': Curves.ease,
    'easeIn': Curves.easeIn,
    'easeInBack': Curves.easeInBack,
    'easeInCirc': Curves.easeInCirc,
    'easeInCubic': Curves.easeInCubic,
    'easeInExpo': Curves.easeInExpo,
    'easeInOut': Curves.easeInOut,
    'easeInOutBack': Curves.easeInOutBack,
    'easeInOutCirc': Curves.easeInOutCirc,
    'easeInOutCubic': Curves.easeInOutCubic,
    'easeInOutCubicEmphasized': Curves.easeInOutCubicEmphasized,
    'easeInOutExpo': Curves.easeInOutExpo,
    'easeInOutQuad': Curves.easeInOutQuad,
    'easeInOutQuart': Curves.easeInOutQuart,
    'easeInOutQuint': Curves.easeInOutQuint,
    'easeInOutSine': Curves.easeInOutSine,
    'easeInQuad': Curves.easeInQuad,
    'easeInQuart': Curves.easeInQuart,
    'easeInQuint': Curves.easeInQuint,
    'easeInSine': Curves.easeInSine,
    'easeInToLinear': Curves.easeInToLinear,
    'easeOut': Curves.easeOut,
    'easeOutBack': Curves.easeOutBack,
    'easeOutCirc': Curves.easeOutCirc,
    'easeOutCubic': Curves.easeOutCubic,
    'easeOutExpo': Curves.easeOutExpo,
    'easeOutQuad': Curves.easeOutQuad,
    'easeOutQuart': Curves.easeOutQuart,
    'easeOutQuint': Curves.easeOutQuint,
    'easeOutSine': Curves.easeOutSine,
    'elasticIn': Curves.elasticIn,
    'elasticInOut': Curves.elasticInOut,
    'elasticOut': Curves.elasticOut,
    'fastEaseInToSlowEaseOut': Curves.fastEaseInToSlowEaseOut,
    'fastLinearToSlowEaseIn': Curves.fastLinearToSlowEaseIn,
    'fastOutSlowIn': Curves.fastOutSlowIn,
    'linear': Curves.linear,
    'linearToEaseOut': Curves.linearToEaseOut,
    'slowMiddle': Curves.slowMiddle,
    // \todo Add more curves.
  };

  String get s =>
      curveList.keys.firstWhereOrNull(
        (key) => curveList[key] == this,
      ) ??
      '';
}

extension CurveBuildStringExtension on String {
  Curve? get buildCurve => CurveExtension.curveList[this];

  bool get isCurve => CurveExtension.curveList.keys.contains(this);
}
