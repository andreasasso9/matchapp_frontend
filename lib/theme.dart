import 'package:material_ui/material_ui.dart';

// Apple Design System tokens converted for Flutter
// Based on DESIGN.md from getdesign.md Apple analysis

// Color tokens from the Apple design system
const Color primary = Color(0xFF0066CC);       // Action Blue
const Color primaryFocus = Color(0xFF0071E3);   // Focus Blue
const Color primaryOnDark = Color(0xFF2997FF);  // Sky Link Blue
const Color accentBlue = Color(0xFF0066CC);     // Accent Blue (same as primary)
const Color errorDestructive = Color(0xFFFF3B30); // Error/Alert Red
const Color ink = Color(0xFF1D1D1F);            // Near-Black Ink
const Color body = Color(0xFF1D1D1F);           // Body (same as ink on light)
const Color bodyOnDark = Color(0xFFFFFFFF);     // Body on dark
const Color bodyMuted = Color(0xFFCCCCCC);      // Body Muted
const Color inkMuted80 = Color(0xFF333333);     // Ink Muted 80
const Color inkMuted40 = Color(0xFF808080);     // Ink Muted 40
const Color inkMuted48 = Color(0xFF7A7A7A);     // Ink Muted 48
const Color dividerSoft = Color(0xFFF0F0F0);    // Divider Soft
const Color hairline = Color(0xFFE0E0E0);       // Hairline
const Color canvas = Color(0xFFFFFFFF);         // Pure White
const Color canvasParchment = Color(0xFFF5F5F7); // Parchment
const Color surfacePearl = Color(0xFFF2F2F7);   // Pearl Button
const Color surfaceTile1 = Color(0xFF272729);   // Near-Black Tile 1
const Color surfaceTile2 = Color(0xFF2A2A2C);   // Near-Black Tile 2
const Color surfaceTile3 = Color(0xFF252527);   // Near-Black Tile 3
const Color surfaceBlack = Color(0xFF000000);   // Pure Black
const Color surfaceChipTranslucent = Color(0xFFD2D2D7); // Translucent Chip Gray
const double roundedSection = 16;


// Spacing values (base unit: 8px) - using doubles, not EdgeInsets
const double spacingXxs = 4;
const double spacingXs = 8;
const double spacingSm = 12;
const double spacingMd = 17;
const double spacingLg = 24;
const double spacingXl = 32;
const double spacingXxl = 48;
const double spacingXXl = 48; // alias for consistency
const double spacingSection = 80;

// Border radius tokens
const double roundedNone = 0;
const double roundedXs = 5;
const double roundedSm = 8;
const double roundedMd = 11;
const double roundedLg = 18;
const double roundedPill = 9999; // full pill
const double roundedFull = 9999; // circular


// App theme data combining all tokens
ThemeData appleTheme() {
  return ThemeData(
    useMaterial3: false, // We're applying a custom design system, not Material 3
    brightness: Brightness.light,
    primaryColor: primary,
    colorScheme: ColorScheme.light(
      primary: primary,
      onPrimary: Colors.white,
      secondary: canvasParchment,
      onSecondary: ink,
      surface: canvas,
      onSurface: ink,
      error: inkMuted48,
      onError: Colors.white,
      brightness: Brightness.light,
    ),
    scaffoldBackgroundColor: canvas,
    appBarTheme: const AppBarTheme(
      backgroundColor: surfaceBlack,
      foregroundColor: Colors.white,
      elevation: 0,
    ),
  );
}

// Helper to get onDark color depending on surface
Color getOnDark(BuildContext context) {
  final theme = Theme.of(context);
  return theme.brightness == Brightness.light ? Colors.white : ink;
}

// Component builders following Apple design patterns

// Primary pill button
ElevatedButton buildPrimaryPill({
  required VoidCallback onPressed,
  required Widget child,
  bool disabled = false,
}) {
  return ElevatedButton(
    onPressed: disabled ? null : onPressed,
    style: ElevatedButton.styleFrom(
      backgroundColor: primary,
      foregroundColor: Colors.white,
      minimumSize: const Size(44, 44),
      padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 11),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(roundedPill),
      ),
      elevation: 0,
    ),
    child: child,
  );
}

// Secondary pill (ghost)
OutlinedButton buildSecondaryPill({
  required VoidCallback onPressed,
  required Widget child,
}) {
  return OutlinedButton(
    onPressed: onPressed,
    style: OutlinedButton.styleFrom(
      foregroundColor: primary,
      minimumSize: const Size(44, 44),
      padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 11),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(roundedPill),
        side: const BorderSide(color: primary),
      ),
      elevation: 0,
    ),
    child: child,
  );
}

// Pearl capsule button
OutlinedButton buildPearlCapsule({
  required VoidCallback onPressed,
  required Widget child,
}) {
  return OutlinedButton(
    onPressed: onPressed,
    style: OutlinedButton.styleFrom(
      foregroundColor: inkMuted80,
      backgroundColor: surfacePearl,
      minimumSize: const Size(36, 36),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(roundedMd),
        side: const BorderSide(color: dividerSoft),
      ),
      elevation: 0,
    ),
    child: child,
  );
}

// Dark utility button
OutlinedButton buildDarkUtility({
  required VoidCallback onPressed,
  required Widget child,
}) {
  return OutlinedButton(
    onPressed: onPressed,
    style: OutlinedButton.styleFrom(
      foregroundColor: bodyOnDark,
      minimumSize: const Size(40, 40),
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(roundedSm),
        side: const BorderSide(color: ink),
      ),
      elevation: 0,
    ),
    child: child,
  );
}

// Product tile light - returns a Container with the tile styling
Container productTileLight({
  required Widget child,
  VoidCallback? onTap,
}) {
  return Container(
    color: canvas,
    padding: EdgeInsets.all(spacingSection),
    child: GestureDetector(
      onTap: onTap ?? () {},
      child: child,
    ),
  );
}

// Product tile dark
Container productTileDark({
  required Widget child,
  VoidCallback? onTap,
}) {
  return Container(
    color: surfaceTile1,
    padding: EdgeInsets.all(spacingSection),
    child: GestureDetector(
      onTap: onTap ?? () {},
      child: child,
    ),
  );
}

// Product tile with dark mode support
Container productTile({
  required bool isDark,
  required Widget child,
  VoidCallback? onTap,
}) {
  return Container(
    color: isDark ? surfaceTile1 : canvas,
    padding: EdgeInsets.all(spacingSection),
    child: GestureDetector(
      onTap: onTap ?? () {},
      child: child,
    ),
  );
}

// Store utility card
Container storeUtilityCard({
  required Widget child,
}) {
  return Container(
    color: canvas,
    child: child,
  );
}

// Search input
TextField searchInput({
  required TextEditingController controller,
  required ValueChanged<String> onChanged,
  required ValueChanged<String> onSubmitted,
}) {
  return TextField(
    controller: controller,
    onChanged: onChanged,
    onSubmitted: onSubmitted,
    decoration: const InputDecoration(
      hintText: 'Search',
      border: OutlineInputBorder(
        borderRadius: BorderRadius.all(Radius.circular(roundedPill)),
      ),
      contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 14),
    ),
  );
}

// Floating sticky bar
Container floatingStickyBar({
  required Widget child,
}) {
  return Container(
    color: canvasParchment,
    padding: EdgeInsets.all(spacingLg),
    child: child,
  );
}

// Global nav
Container globalNav({
  required List<Widget> actions,
  required VoidCallback onMenuTap,
}) {
  return Container(
    color: surfaceBlack,
    height: 44,
    padding: EdgeInsets.symmetric(horizontal: spacingLg),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        ...actions,
      ],
    ),
  );
}

// Sub nav frosted
Container subNavFrosted({
  required Widget child,
}) {
  return Container(
    color: canvasParchment,
    height: 52,
    padding: EdgeInsets.symmetric(horizontal: spacingLg),
    child: child,
  );
}