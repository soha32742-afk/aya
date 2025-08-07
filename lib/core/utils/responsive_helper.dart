import 'package:flutter/material.dart';

class ResponsiveHelper {
  // Breakpoints for different screen sizes
  static const double mobileBreakpoint = 600;
  static const double tabletBreakpoint = 1024;
  static const double desktopBreakpoint = 1440;

  // Device type enum
  static DeviceType getDeviceType(double width) {
    if (width < mobileBreakpoint) {
      return DeviceType.mobile;
    } else if (width < tabletBreakpoint) {
      return DeviceType.tablet;
    } else {
      return DeviceType.desktop;
    }
  }

  // Screen size helpers
  static bool isMobile(BuildContext context) {
    return MediaQuery.of(context).size.width < mobileBreakpoint;
  }

  static bool isTablet(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    return width >= mobileBreakpoint && width < tabletBreakpoint;
  }

  static bool isDesktop(BuildContext context) {
    return MediaQuery.of(context).size.width >= tabletBreakpoint;
  }

  // Get columns count for grid based on screen size
  static int getGridColumns(BuildContext context, {
    int mobileColumns = 1,
    int tabletColumns = 2,
    int desktopColumns = 3,
  }) {
    final width = MediaQuery.of(context).size.width;
    if (width < mobileBreakpoint) {
      return mobileColumns;
    } else if (width < tabletBreakpoint) {
      return tabletColumns;
    } else {
      return desktopColumns;
    }
  }

  // Get padding based on screen size
  static EdgeInsets getScreenPadding(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    if (width < mobileBreakpoint) {
      return const EdgeInsets.all(16);
    } else if (width < tabletBreakpoint) {
      return const EdgeInsets.all(24);
    } else {
      return const EdgeInsets.symmetric(horizontal: 48, vertical: 24);
    }
  }

  // Get horizontal padding for content
  static EdgeInsets getHorizontalPadding(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    if (width < mobileBreakpoint) {
      return const EdgeInsets.symmetric(horizontal: 16);
    } else if (width < tabletBreakpoint) {
      return const EdgeInsets.symmetric(horizontal: 32);
    } else {
      return const EdgeInsets.symmetric(horizontal: 64);
    }
  }

  // Get card aspect ratio based on screen size
  static double getCardAspectRatio(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    if (width < mobileBreakpoint) {
      return 0.75; // More vertical on mobile
    } else if (width < tabletBreakpoint) {
      return 0.8;
    } else {
      return 0.85; // More square on desktop
    }
  }

  // Get maximum width for content containers
  static double getMaxContentWidth(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    if (screenWidth < mobileBreakpoint) {
      return screenWidth;
    } else if (screenWidth < tabletBreakpoint) {
      return 600;
    } else {
      return 1200;
    }
  }

  // Get font size multiplier based on screen size
  static double getFontSizeMultiplier(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    if (width < mobileBreakpoint) {
      return 1.0;
    } else if (width < tabletBreakpoint) {
      return 1.1;
    } else {
      return 1.2;
    }
  }

  // Get icon size based on screen size
  static double getIconSize(BuildContext context, {
    double baseSize = 24,
  }) {
    final multiplier = getFontSizeMultiplier(context);
    return baseSize * multiplier;
  }

  // Get app bar height based on screen size
  static double getAppBarHeight(BuildContext context) {
    if (isMobile(context)) {
      return kToolbarHeight;
    } else {
      return kToolbarHeight + 16;
    }
  }

  // Check if should use sidebar navigation instead of bottom navigation
  static bool shouldUseSidebar(BuildContext context) {
    return isDesktop(context);
  }

  // Get navigation rail width
  static double getNavigationRailWidth(BuildContext context) {
    if (isDesktop(context)) {
      return 280;
    } else {
      return 72;
    }
  }

  // Get dialog constraints based on screen size
  static BoxConstraints getDialogConstraints(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;
    if (isMobile(context)) {
      return BoxConstraints(
        maxWidth: screenSize.width * 0.9,
        maxHeight: screenSize.height * 0.8,
      );
    } else if (isTablet(context)) {
      return BoxConstraints(
        maxWidth: 500,
        maxHeight: screenSize.height * 0.8,
      );
    } else {
      return BoxConstraints(
        maxWidth: 600,
        maxHeight: screenSize.height * 0.8,
      );
    }
  }

  // Get responsive margin/padding values
  static double getResponsiveValue(
    BuildContext context, {
    required double mobile,
    double? tablet,
    double? desktop,
  }) {
    final width = MediaQuery.of(context).size.width;
    if (width < mobileBreakpoint) {
      return mobile;
    } else if (width < tabletBreakpoint) {
      return tablet ?? mobile * 1.5;
    } else {
      return desktop ?? mobile * 2;
    }
  }

  // Get orientation-aware spacing
  static double getOrientationSpacing(BuildContext context) {
    final orientation = MediaQuery.of(context).orientation;
    if (orientation == Orientation.landscape && isMobile(context)) {
      return 8; // Reduce spacing in landscape mobile
    }
    return 16;
  }

  // Check if should show extended navigation labels
  static bool shouldShowExtendedLabels(BuildContext context) {
    return !isMobile(context);
  }

  // Get bottom sheet height based on content and screen size
  static double getBottomSheetHeight(BuildContext context, double contentHeight) {
    final screenHeight = MediaQuery.of(context).size.height;
    final maxHeight = screenHeight * 0.9;
    
    if (isMobile(context)) {
      return contentHeight.clamp(300, maxHeight);
    } else {
      return contentHeight.clamp(400, maxHeight);
    }
  }
}

enum DeviceType {
  mobile,
  tablet,
  desktop,
}

// Responsive widget builder
class ResponsiveBuilder extends StatelessWidget {
  final Widget Function(BuildContext context, DeviceType deviceType) builder;
  
  const ResponsiveBuilder({
    super.key,
    required this.builder,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final deviceType = ResponsiveHelper.getDeviceType(constraints.maxWidth);
        return builder(context, deviceType);
      },
    );
  }
}

// Responsive container that centers content and applies max width
class ResponsiveContainer extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry? padding;
  final double? maxWidth;
  
  const ResponsiveContainer({
    super.key,
    required this.child,
    this.padding,
    this.maxWidth,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: padding ?? ResponsiveHelper.getHorizontalPadding(context),
      child: Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxWidth: maxWidth ?? ResponsiveHelper.getMaxContentWidth(context),
          ),
          child: child,
        ),
      ),
    );
  }
}

// Responsive grid view
class ResponsiveGrid extends StatelessWidget {
  final List<Widget> children;
  final int? mobileColumns;
  final int? tabletColumns;
  final int? desktopColumns;
  final double spacing;
  final double runSpacing;
  final double? childAspectRatio;
  
  const ResponsiveGrid({
    super.key,
    required this.children,
    this.mobileColumns = 1,
    this.tabletColumns = 2,
    this.desktopColumns = 3,
    this.spacing = 16,
    this.runSpacing = 16,
    this.childAspectRatio,
  });

  @override
  Widget build(BuildContext context) {
    final columns = ResponsiveHelper.getGridColumns(
      context,
      mobileColumns: mobileColumns!,
      tabletColumns: tabletColumns!,
      desktopColumns: desktopColumns!,
    );
    
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: columns,
        crossAxisSpacing: spacing,
        mainAxisSpacing: runSpacing,
        childAspectRatio: childAspectRatio ?? ResponsiveHelper.getCardAspectRatio(context),
      ),
      itemCount: children.length,
      itemBuilder: (context, index) => children[index],
    );
  }
}