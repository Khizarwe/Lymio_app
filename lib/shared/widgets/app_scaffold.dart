import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/utils/app_sizes.dart';

/// Base scaffold with consistent background and optional app bar.
///
/// - [title] is optional. When null, no AppBar is rendered.
/// - [backgroundDecoration] allows gradient or image backgrounds.
/// - [withPadding] controls horizontal padding on the body (default true).
/// - [extendBodyBehindAppBar] lifts the body under a transparent app bar.
class AppScaffold extends StatelessWidget {
  const AppScaffold({
    super.key,
    this.title,
    required this.body,
    this.actions,
    this.floatingActionButton,
    this.backgroundDecoration,
    this.withPadding = true,
    this.extendBodyBehindAppBar = false,
    this.resizeToAvoidBottomInset,
  });

  final String? title;
  final Widget body;
  final List<Widget>? actions;
  final Widget? floatingActionButton;
  final BoxDecoration? backgroundDecoration;
  final bool withPadding;
  final bool extendBodyBehindAppBar;
  final bool? resizeToAvoidBottomInset;

  @override
  Widget build(BuildContext context) {
    final bool hasDecoration = backgroundDecoration != null;

    Widget content = withPadding
        ? Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSizes.paddingMedium,
            ),
            child: body,
          )
        : body;

    if (!extendBodyBehindAppBar) {
      content = SafeArea(child: content);
    }

    if (hasDecoration) {
      content = DecoratedBox(
        decoration: backgroundDecoration!,
        child: content,
      );
    }

    return Scaffold(
      backgroundColor:
          hasDecoration ? Colors.transparent : AppColors.background,
      extendBodyBehindAppBar: extendBodyBehindAppBar,
      resizeToAvoidBottomInset: resizeToAvoidBottomInset,
      appBar: title != null
          ? AppBar(
              title: Text(
                title!,
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      color: AppColors.textPrimary,
                    ),
              ),
              backgroundColor:
                  hasDecoration ? Colors.transparent : AppColors.background,
              foregroundColor: AppColors.textPrimary,
              actions: actions,
              elevation: 0,
              scrolledUnderElevation: 0,
            )
          : null,
      body: content,
      floatingActionButton: floatingActionButton,
    );
  }
}
