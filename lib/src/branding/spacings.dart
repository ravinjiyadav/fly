import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class Insets {
  const Insets._();

  static const double xss = 2.0;
  static const double xs = 4.0;
  static const double sm = 6.0;
  static const double med = 8.0;
  static const double lg = 16.0;
  static const double xl = 20.0;
  static const double xxl = 24.0;
  static const double offset = 48.0;

  static const double pageMargin = 16.0;
}

extension SpacingsX on BuildContext {
  double get xssW => w(Insets.xss);

  double get xsW => w(Insets.xs);

  double get smW => w(Insets.sm);

  double get medW => w(Insets.med);

  double get lgW => w(Insets.lg);

  double get xlW => w(Insets.xl);

  double get xxlW => w(Insets.xxl);

  double get offsetW => w(Insets.offset);

  double get xssH => w(Insets.xss);

  double get xsH => w(Insets.xs);

  double get smH => w(Insets.sm);

  double get medH => w(Insets.med);

  double get lgH => w(Insets.lg);

  double get xlH => w(Insets.xl);

  double get xxlH => w(Insets.xxl);

  double get offsetH => w(Insets.offset);

  double get xssI => w(Insets.xss);

  double get xsI => w(Insets.xs);

  double get smI => w(Insets.sm);

  double get medI => w(Insets.med);

  double get lgI => w(Insets.lg);

  double get xlI => w(Insets.xl);

  double get xxlI => w(Insets.xxl);

  double get offsetI => w(Insets.offset);

  double get topGap => xlI;

  double get bottomGap => xxlI;

  double get gutterSpace => lgI;
}
