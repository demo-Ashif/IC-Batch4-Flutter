import 'package:flutter/material.dart';

/// Utility class for responsive design
/// Provides breakpoints and helper methods for creating responsive layouts
class ResponsiveHelper {
  // Breakpoints definition
  static const double mobileBreakpoint = 600;
  static const double tabletBreakpoint = 1200;

  /// Get current screen width
  static double screenWidth(BuildContext context) {
    return MediaQuery.of(context).size.width;
  }

  /// Get current screen height
  static double screenHeight(BuildContext context) {
    return MediaQuery.of(context).size.height;
  }

  /// Check if current screen is mobile (< 600px)
  static bool isMobile(BuildContext context) {
    return screenWidth(context) < mobileBreakpoint;
  }

  /// Check if current screen is tablet (600px - 1200px)
  static bool isTablet(BuildContext context) {
    final width = screenWidth(context);
    return width >= mobileBreakpoint && width < tabletBreakpoint;
  }

  /// Check if current screen is desktop (> 1200px)
  static bool isDesktop(BuildContext context) {
    return screenWidth(context) >= tabletBreakpoint;
  }

  /// Get responsive font size based on screen width
  /// Returns mobile size for < 600px, tablet for 600-1200px, desktop for > 1200px
  static double getResponsiveFontSize(
    BuildContext context, {
    required double mobile,
    required double tablet,
    required double desktop,
  }) {
    if (isMobile(context)) return mobile;
    if (isTablet(context)) return tablet;
    return desktop;
  }

  /// Get responsive spacing (padding/margin) based on screen width
  static double getResponsiveSpacing(
    BuildContext context, {
    required double mobile,
    required double tablet,
    required double desktop,
  }) {
    if (isMobile(context)) return mobile;
    if (isTablet(context)) return tablet;
    return desktop;
  }

  /// Get responsive width percentage
  /// mobileScale: scale for mobile (typically 1.0 = 100%)
  /// tabletScale: scale for tablet (typically 0.8-0.9)
  /// desktopScale: scale for desktop (typically 0.6-0.7 for max-width constraints)
  static double getResponsiveWidth(
    BuildContext context, {
    required double mobileScale,
    required double tabletScale,
    required double desktopScale,
  }) {
    final screenWidth = ResponsiveHelper.screenWidth(context);

    if (isMobile(context)) {
      return screenWidth * mobileScale;
    } else if (isTablet(context)) {
      return screenWidth * tabletScale;
    } else {
      return screenWidth * desktopScale;
    }
  }

  /// Get responsive column count for grid layouts
  static int getResponsiveColumnCount(
    BuildContext context, {
    required int mobile,
    required int tablet,
    required int desktop,
  }) {
    if (isMobile(context)) return mobile;
    if (isTablet(context)) return tablet;
    return desktop;
  }

  /// Get constraints for maximum content width
  /// Useful for maintaining readable line lengths on large screens
  static double getMaxContentWidth(BuildContext context) {
    const double maxWidth = 1200.0;
    return screenWidth(context) > maxWidth ? maxWidth : screenWidth(context);
  }
}

/// Widget that applies responsive padding
class ResponsivePadding extends StatelessWidget {
  final Widget child;
  final double mobile;
  final double tablet;
  final double desktop;
  final bool? all;
  final double? horizontal;
  final double? vertical;
  final double? top;
  final double? bottom;
  final double? left;
  final double? right;

  const ResponsivePadding({
    super.key,
    required this.child,
    this.mobile = 16.0,
    this.tablet = 24.0,
    this.desktop = 32.0,
    this.all,
    this.horizontal,
    this.vertical,
    this.top,
    this.bottom,
    this.left,
    this.right,
  });

  @override
  Widget build(BuildContext context) {
    final padding = ResponsiveHelper.isMobile(context)
        ? mobile
        : ResponsiveHelper.isTablet(context)
        ? tablet
        : desktop;

    EdgeInsets paddingValue;

    if (all == true) {
      paddingValue = EdgeInsets.all(padding);
    } else if (horizontal != null || vertical != null) {
      paddingValue = EdgeInsets.symmetric(
        horizontal: ResponsiveHelper.getResponsiveSpacing(
          context,
          mobile: horizontal ?? mobile,
          tablet: horizontal ?? tablet,
          desktop: horizontal ?? desktop,
        ),
        vertical: ResponsiveHelper.getResponsiveSpacing(
          context,
          mobile: vertical ?? mobile,
          tablet: vertical ?? tablet,
          desktop: vertical ?? desktop,
        ),
      );
    } else {
      paddingValue = EdgeInsets.only(
        top: top ?? padding,
        bottom: bottom ?? padding,
        left: left ?? padding,
        right: right ?? padding,
      );
    }

    return Padding(padding: paddingValue, child: child);
  }
}

/// Widget that applies responsive font size
class ResponsiveText extends StatelessWidget {
  final String text;
  final double mobile;
  final double tablet;
  final double desktop;
  final TextStyle? style;
  final TextAlign? align;
  final int? maxLines;
  final TextOverflow? overflow;

  const ResponsiveText({
    super.key,
    required this.text,
    this.mobile = 14.0,
    this.tablet = 16.0,
    this.desktop = 18.0,
    this.style,
    this.align,
    this.maxLines,
    this.overflow,
  });

  @override
  Widget build(BuildContext context) {
    final fontSize = ResponsiveHelper.getResponsiveFontSize(
      context,
      mobile: mobile,
      tablet: tablet,
      desktop: desktop,
    );

    return Text(
      text,
      style:
          style?.copyWith(fontSize: fontSize) ?? TextStyle(fontSize: fontSize),
      textAlign: align,
      maxLines: maxLines,
      overflow: overflow,
    );
  }
}

/// Widget that shows different content based on screen size
class ResponsiveBuilder extends StatelessWidget {
  final Widget mobile;
  final Widget tablet;
  final Widget desktop;

  const ResponsiveBuilder({
    super.key,
    required this.mobile,
    required this.tablet,
    required this.desktop,
  });

  @override
  Widget build(BuildContext context) {
    if (ResponsiveHelper.isMobile(context)) return mobile;
    if (ResponsiveHelper.isTablet(context)) return tablet;
    return desktop;
  }
}
