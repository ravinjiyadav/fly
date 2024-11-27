import 'package:flex_color_scheme/flex_color_scheme.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  const AppTheme._();

  static const AppTheme _instance = AppTheme._();

  static AppTheme get instance => _instance;

  ThemeData light() {
    return FlexThemeData.light(
      scheme: FlexScheme.bahamaBlue,
      appBarStyle: FlexAppBarStyle.surface,
      subThemesData: const FlexSubThemesData(
        interactionEffects: true,
        tintedDisabledControls: true,
        useM2StyleDividerInM3: true,
        adaptiveInputDecoratorRadius: FlexAdaptive.all(),
        blendOnLevel: 10,
        blendOnColors: false,
        chipRadius: 16,
        inputDecoratorIsFilled: false,
        useMaterial3Typography: true,
        alignedDropdown: true,
        useInputDecoratorThemeInDialogs: true,
        navigationBarBackgroundSchemeColor: SchemeColor.surfaceContainer,
        tabBarDividerColor: Color(0x00000000),
      ),
      visualDensity: FlexColorScheme.comfortablePlatformDensity,
      cupertinoOverrideTheme: const CupertinoThemeData(applyThemeToAll: true),
      fontFamily: GoogleFonts.notoSans().fontFamily,
    );
  }

  ThemeData dark() {
    return FlexThemeData.dark(
      scheme: FlexScheme.bahamaBlue,
      surfaceMode: FlexSurfaceMode.levelSurfacesLowScaffold,
      blendLevel: 13,
      subThemesData: const FlexSubThemesData(
        blendOnLevel: 20,
        blendOnColors: false,
        chipRadius: 16,
        inputDecoratorIsFilled: false,
        useMaterial3Typography: true,
        useM2StyleDividerInM3: true,
        alignedDropdown: true,
        useInputDecoratorThemeInDialogs: true,
        navigationBarBackgroundSchemeColor: SchemeColor.surfaceContainer,
        tabBarDividerColor: Color(0x00000000),
      ),
      visualDensity: FlexColorScheme.comfortablePlatformDensity,
      useMaterial3: true,
      swapLegacyOnMaterial3: true,
      fontFamily: GoogleFonts.notoSans().fontFamily,
    );
  }
}
