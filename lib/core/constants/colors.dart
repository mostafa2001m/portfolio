import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:portfolio/core/theme/theme_controller.dart';

class AppColors {
  static final ThemeController themeController = Get.find<ThemeController>();

  /////////// Main colors
  static Color get kSurfaceColor =>
      themeController.isDarkMode.value ? _gray900 : _white50;

  static Color get projectCardColor =>
      themeController.isDarkMode.value ? Color(0xFF1C1C1E) : white200;

  static const Color primary = _primary900; // Use this instead of _primary900
  static const Color onPrimary = _white50; // Use this instead of _white

  // static const Color secondary = _gray900; // Use this instead of _gray900
  static Color get secondary =>
      themeController.isDarkMode.value ? onPrimary : _gray900;

  static Color get secondaryAlwaysBlack => _gray900;
  static Color get secondaryButtonBackground =>
      themeController.isDarkMode.value ? _gray900 : onPrimary;

  static const Color onSecondary = _gray50; // Use this instead of _gray50

  static const Color error = _error500; // Use this instead of _error500
  static const Color onError = _white50; // Use this instead of _white

  static const Color transparent = Colors.transparent;
  static const Color black = Colors.black;
  static const Color blackWithObacity20 = Color.fromRGBO(0, 0, 0, 0.2);
  // static const Color kSurfaceColor = _white50;

  static const Color falconsColor = Color(0xFFD3B62B);
  static const Color matInsightColor = Color(0xFFFF5000);
  static const Color naqiColor = Color(0xFF34BBCC);
  static const Color zwapitColor =
      Color(0xFF0055D4); // Use this instead of _primary900
  static const Color necleEssColor = Color(0xFF02AA9D);

  // Public Shades (Available for UI elements if needed)
  static const Color _white50 = Color(0xFFFFFFFF);
  static const Color white100 = Color(0xFFF8F8F8);
  static const Color white200 = Color(0xFFF2F2F2);
  static const Color white300 = Color(0xFFEBEBEB);
  static const Color white400 = Color(0xFFE5E5E5);
  static const Color white500 = Color(0xFFDFE0DF);
  static const Color white600 = Color(0xFFD8D8D8);
  static const Color white700 = Color(0xFFD1D1D1);
  static const Color white800 = Color(0xFFCACACA);
  static const Color white900 = Color(0xFFC3C3C3);

  // Gray Shades
  static const Color gray25 = Color(0xFFFCFCFD);
  static const Color grayObacity50 = Color.fromRGBO(158, 158, 158, 1);
  static const Color _gray50 = Color(0XFFF9FAFB);
  static const Color gray100 = Color(0xFFF2F4F7);
  static const Color gray200 = Color(0xFFEAECF0);
  static const Color gray300 = Color(0xFFD0D5DD);
  static const Color gray400 = Color(0xFF98A2B3);
  static const Color gray500 = Color(0xFF667085);
  static const Color gray600 = Color(0xFF475467);
  static const Color gray700 = Color(0xFF344054);
  static const Color gray800 = Color(0xFF1D2939);
  static const Color _gray900 = Color(0xFF101828);

  // Primary Shades
  static const Color primary25 = Color(0xFFFFF1F0);
  static const Color primary50 = Color(0xFFFCEBEC);
  static const Color primary100 = Color(0xFFFAD8D8);
  static const Color primary200 = Color(0xFFF7C4C5);
  static const Color primary300 = Color(0xFFF4B1B2);
  static const Color primary400 = Color(0xFFF19D9E);
  static const Color primary500 = Color(0xFFEF8A8B);
  static const Color primary600 = Color(0xFFEC7778);
  static const Color primary700 = Color(0xFFE96365);
  static const Color primary800 = Color(0xFFE75051);
  static const Color _primary900 = Color(0xFFE43C3E);

  // Error Shades
  static const Color error25 = Color(0xFFFFFBFA);
  static const Color error50 = Color(0xFFFEF3F2);
  static const Color error100 = Color(0xFFFEE4E2);
  static const Color error200 = Color(0xFFFECDCA);
  static const Color error300 = Color(0xFFFDA29B);
  static const Color error400 = Color(0xFFF97066);
  static const Color _error500 = Color(0xFFF04438);
  static const Color error600 = Color(0xFFD92D20);
  static const Color error700 = Color(0xFFB42318);
  static const Color error800 = Color(0xFF912018);
  static const Color error900 = Color(0xFF7A271A);

  // Warning Shades
  static const Color warning25 = Color(0xFFFFFCF5);
  static const Color warning50 = Color(0xFFFFFAEB);
  static const Color warning100 = Color(0xFFFEF0C7);
  static const Color warning200 = Color(0xFFFEDF89);
  static const Color warning300 = Color(0xFFFEC84B);
  static const Color warning400 = Color(0xFFFDB022);
  static const Color warning500 = Color(0xFFF79009);
  static const Color warning600 = Color(0xFFDC6803);
  static const Color warning700 = Color(0xFFB54708);
  static const Color warning800 = Color(0xFF93370D);
  static const Color warning900 = Color(0xFF7A2E0E);

  // Success Shades
  static const Color success25 = Color(0xFFF6FEF9);
  static const Color success50 = Color(0xFFECFDF3);
  static const Color success100 = Color(0xFFD1FADF);
  static const Color success200 = Color(0xFFA6F4C5);
  static const Color success300 = Color(0xFF6CE9A6);
  static const Color success400 = Color(0xFF32D583);
  static const Color success500 = Color(0xFF12B76A);
  static const Color success600 = Color(0xFF039855);
  static const Color success700 = Color(0xFF027A48);
  static const Color success800 = Color(0xFF05603A);
  static const Color success900 = Color(0xFF054F31);

  // Light Blue Shades
  static const Color lightBlue25 = Color(0xFFF5FBFF);
  static const Color lightBlue50 = Color(0xFFF0F9FF);
  static const Color lightBlue100 = Color(0xFFE0F2FE);
  static const Color lightBlue200 = Color(0xFFB9E6FE);
  static const Color lightBlue300 = Color(0xFF7CD4FD);
  static const Color lightBlue400 = Color(0xFF36BFFA);
  static const Color lightBlue500 = Color(0xFF0BA5EC);
  static const Color lightBlue600 = Color(0xFF0086C9);
  static const Color lightBlue700 = Color(0xFF026AA2);
  static const Color lightBlue800 = Color(0xFF065986);
  static const Color lightBlue900 = Color(0xFF0B4A6F);

  // Blue Shades
  static const Color blue25 = Color(0xFFF5FAFF);
  static const Color blue50 = Color(0xFFEFF8FF);
  static const Color blue100 = Color(0xFFD1E9FF);
  static const Color blue200 = Color(0xFFB2DDFF);
  static const Color blue300 = Color(0xFF84CAFF);
  static const Color blue400 = Color(0xFF53B1FD);
  static const Color blue500 = Color(0xFF2E90FA);
  static const Color blue600 = Color(0xFF1570EF);
  static const Color blue700 = Color(0xFF175CD3);
  static const Color blue800 = Color(0xFF1849A9);
  static const Color blue900 = Color(0xFF194185);

  // Purple Shades
  static const Color purple25 = Color(0xFFFAFAFF);
  static const Color purple50 = Color(0xFFF4F3FF);
  static const Color purple100 = Color(0xFFEBE9FE);
  static const Color purple200 = Color(0xFFD9D6FE);
  static const Color purple300 = Color(0xFFBDB4FE);
  static const Color purple400 = Color(0xFF9B8AFB);
  static const Color purple500 = Color(0xFF7A5AF8);
  static const Color purple600 = Color(0xFF6938EF);
  static const Color purple700 = Color(0xFF5925DC);
  static const Color purple800 = Color(0xFF4A1FB8);
  static const Color purple900 = Color(0xFF3E1C96);

  // Pink Shades
  static const Color pink25 = Color(0xFFFEF6FB);
  static const Color pink50 = Color(0xFFFDF2FA);
  static const Color pink100 = Color(0xFFFCE7F6);
  static const Color pink200 = Color(0xFFFCCEEE);
  static const Color pink300 = Color(0xFFFAA7E0);
  static const Color pink400 = Color(0xFFF670C7);
  static const Color pink500 = Color(0xFFEE46BC);
  static const Color pink600 = Color(0xFFDD2590);
  static const Color pink700 = Color(0xFFC11574);
  static const Color pink800 = Color(0xFF9E165F);
  static const Color pink900 = Color(0xFF851651);

  // Orange Shades
  static const Color orange25 = Color(0xFFFFFAF5);
  static const Color orange50 = Color(0xFFFFF6ED);
  static const Color orange100 = Color(0xFFFFEAD5);
  static const Color orange200 = Color(0xFFFDDCAB);
  static const Color orange300 = Color(0xFFFEB273);
  static const Color orange400 = Color(0xFFFD853A);
  static const Color orange500 = Color(0xFFFB6514);
  static const Color orange600 = Color(0xFFEC4A0A);
  static const Color orange700 = Color(0xFFC4320A);
  static const Color orange800 = Color(0xFF9C2A10);
  static const Color orange900 = Color(0xFF7E2410);
}
