import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/app_breakpoints.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../theme/presentation/bloc/theme_bloc.dart';
import '../../../theme/presentation/bloc/theme_event.dart';
import '../../../theme/presentation/bloc/theme_state.dart';
import '../../domain/entities/portfolio_profile.dart';
import '../../domain/entities/project_category.dart';

/// Sticky frosted glass navigation header adapting cleanly between
/// desktop/web horizontal links and mobile collapsible drawer.
class PortfolioHeader extends StatelessWidget {
  const PortfolioHeader({
    required this.profile,
    required this.activeSection,
    required this.isMobileMenuOpen,
    required this.onSectionSelected,
    required this.onToggleMobileMenu,
    this.showBackToPortfolio = false,
    this.onBackPressed,
    super.key,
  });

  final PortfolioProfile profile;
  final PortfolioSection activeSection;
  final bool isMobileMenuOpen;
  final ValueChanged<PortfolioSection> onSectionSelected;
  final VoidCallback onToggleMobileMenu;
  final bool showBackToPortfolio;
  final VoidCallback? onBackPressed;

  static const List<PortfolioSection> _navSections = [
    PortfolioSection.experience,
    PortfolioSection.projects,
    PortfolioSection.skills,
    PortfolioSection.contact,
  ];

  @override
  Widget build(BuildContext context) {
    final tokens = context.portfolioTheme;
    final width = MediaQuery.sizeOf(context).width;
    final isDesktop = AppBreakpoints.isDesktop(width);
    final isMobile = AppBreakpoints.isMobile(width);

    return ClipRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
        child: AnimatedContainer(
          duration: AppSpacing.themeSwitchDuration,
          decoration: BoxDecoration(
            color: tokens.headerBackground,
            border: Border(
              bottom: BorderSide(color: tokens.glassBorder),
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(
                    maxWidth: AppBreakpoints.desktopContentMaxWidth,
                  ),
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: isMobile
                          ? AppSpacing.gutterMd
                          : AppSpacing.gutterLg,
                      vertical: isMobile ? 12 : AppSpacing.gutterMd,
                    ),
                    child: Row(
                      children: [
                        if (showBackToPortfolio) ...[
                          _GlassIconButton(
                            tooltip: 'Back to full portfolio',
                            icon: Icons.arrow_back_rounded,
                            size: isMobile ? 36 : 40,
                            onPressed: onBackPressed ??
                                () => onSectionSelected(PortfolioSection.top),
                          ),
                          const SizedBox(width: AppSpacing.gutterSm),
                        ],
                        _BrandIdentity(
                          profile: profile,
                          isMobile: isMobile,
                          onTap: () => onSectionSelected(PortfolioSection.top),
                        ),
                        const Spacer(),
                        if (isDesktop) ...[
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              for (final section in _navSections) ...[
                                _DesktopNavLink(
                                  label: section.webLabel,
                                  isActive: activeSection == section,
                                  onTap: () => onSectionSelected(section),
                                ),
                                if (section != _navSections.last)
                                  const SizedBox(width: AppSpacing.gutterLg),
                              ],
                            ],
                          ),
                          const Spacer(),
                        ],
                        BlocBuilder<ThemeBloc, ThemeState>(
                          builder: (context, themeState) {
                            return _GlassIconButton(
                              key: const Key('theme_toggle_button'),
                              tooltip: 'Toggle color theme',
                              icon: themeState.isDark
                                  ? Icons.light_mode_outlined
                                  : Icons.dark_mode_outlined,
                              size: isMobile ? 36 : 40,
                              onPressed: () => context
                                  .read<ThemeBloc>()
                                  .add(const ToggleTheme()),
                            );
                          },
                        ),
                        if (!isMobile) ...[
                          const SizedBox(width: AppSpacing.gutterSm),
                          _HeaderMailButton(
                            onPressed: () =>
                                onSectionSelected(PortfolioSection.contact),
                          ),
                        ],
                        if (!isDesktop) ...[
                          const SizedBox(width: AppSpacing.gutterXs),
                          _GlassIconButton(
                            key: const Key('mobile_menu_toggle_button'),
                            tooltip: 'Toggle navigation menu',
                            icon: isMobileMenuOpen
                                ? Icons.close_rounded
                                : Icons.menu_rounded,
                            size: isMobile ? 36 : 40,
                            onPressed: onToggleMobileMenu,
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
              ),
              if (!isDesktop)
                AnimatedSize(
                  duration: AppSpacing.stateChangeDuration,
                  curve: Curves.easeOut,
                  child: isMobileMenuOpen
                      ? Container(
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: tokens.glassSurfaceElevated,
                            border: Border(
                              top: BorderSide(color: tokens.glassBorder),
                            ),
                          ),
                          padding: const EdgeInsets.fromLTRB(
                            AppSpacing.gutterMd,
                            AppSpacing.gutterXs,
                            AppSpacing.gutterMd,
                            AppSpacing.gutterMd,
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              for (final section in _navSections)
                                InkWell(
                                  key: Key('drawer_nav_${section.id}'),
                                  borderRadius: BorderRadius.circular(
                                    AppSpacing.radiusDefault,
                                  ),
                                  onTap: () => onSectionSelected(section),
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                      vertical: 10,
                                      horizontal: 4,
                                    ),
                                    child: Text(
                                      section.mobileLabel,
                                      style: AppTypography.labelLg(
                                        color: section ==
                                                PortfolioSection.contact
                                            ? tokens.accentPrimary
                                            : tokens.primaryText,
                                      ),
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        )
                      : const SizedBox.shrink(),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _BrandIdentity extends StatelessWidget {
  const _BrandIdentity({
    required this.profile,
    required this.isMobile,
    required this.onTap,
  });

  final PortfolioProfile profile;
  final bool isMobile;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final tokens = context.portfolioTheme;
    final boxSize = isMobile ? 32.0 : 36.0;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppSpacing.radiusDefault),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: boxSize,
            height: boxSize,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: tokens.primaryButtonBg,
              borderRadius: BorderRadius.circular(AppSpacing.radiusDefault),
              border: Border.all(color: tokens.primaryButtonBorder),
              boxShadow: [
                BoxShadow(
                  color: tokens.primaryButtonBg.withValues(alpha: 0.25),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Text(
              profile.initials,
              style: (isMobile
                      ? AppTypography.labelMd(color: tokens.primaryButtonText)
                      : AppTypography.labelLg(color: tokens.primaryButtonText))
                  .copyWith(fontWeight: FontWeight.w600),
            ),
          ),
          const SizedBox(width: AppSpacing.gutterSm),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                profile.name,
                style: AppTypography.labelLg(color: tokens.primaryText),
              ),
              Text(
                isMobile ? profile.role : profile.webTag,
                style: AppTypography.labelMd(color: tokens.accentPrimary),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _DesktopNavLink extends StatefulWidget {
  const _DesktopNavLink({
    required this.label,
    required this.isActive,
    required this.onTap,
  });

  final String label;
  final bool isActive;
  final VoidCallback onTap;

  @override
  State<_DesktopNavLink> createState() => _DesktopNavLinkState();
}

class _DesktopNavLinkState extends State<_DesktopNavLink> {
  bool _hovering = false;

  @override
  Widget build(BuildContext context) {
    final tokens = context.portfolioTheme;
    final highlighted = _hovering || widget.isActive;

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovering = true),
      onExit: (_) => setState(() => _hovering = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedDefaultTextStyle(
          duration: AppSpacing.stateChangeDuration,
          style: AppTypography.labelLg(
            color: highlighted ? tokens.accentPrimary : tokens.primaryText,
          ),
          child: Text(widget.label),
        ),
      ),
    );
  }
}

class _GlassIconButton extends StatefulWidget {
  const _GlassIconButton({
    required this.tooltip,
    required this.icon,
    required this.size,
    required this.onPressed,
    super.key,
  });

  final String tooltip;
  final IconData icon;
  final double size;
  final VoidCallback onPressed;

  @override
  State<_GlassIconButton> createState() => _GlassIconButtonState();
}

class _GlassIconButtonState extends State<_GlassIconButton> {
  bool _hovering = false;
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final tokens = context.portfolioTheme;

    return Tooltip(
      message: widget.tooltip,
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        onEnter: (_) => setState(() => _hovering = true),
        onExit: (_) => setState(() => _hovering = false),
        child: GestureDetector(
          onTapDown: (_) => setState(() => _pressed = true),
          onTapUp: (_) => setState(() => _pressed = false),
          onTapCancel: () => setState(() => _pressed = false),
          onTap: widget.onPressed,
          child: AnimatedScale(
            scale: _pressed ? 0.95 : 1.0,
            duration: AppSpacing.stateChangeDuration,
            child: AnimatedContainer(
              duration: AppSpacing.stateChangeDuration,
              width: widget.size,
              height: widget.size,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: tokens.secondaryButtonBg,
                borderRadius: BorderRadius.circular(AppSpacing.radiusDefault),
                border: Border.all(
                  color: _hovering
                      ? tokens.glassBorderHighlight
                      : tokens.glassBorder,
                ),
              ),
              child: Icon(
                widget.icon,
                size: 18,
                color: tokens.secondaryButtonText,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _HeaderMailButton extends StatefulWidget {
  const _HeaderMailButton({required this.onPressed});

  final VoidCallback onPressed;

  @override
  State<_HeaderMailButton> createState() => _HeaderMailButtonState();
}

class _HeaderMailButtonState extends State<_HeaderMailButton> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final tokens = context.portfolioTheme;
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTapDown: (_) => setState(() => _pressed = true),
        onTapUp: (_) => setState(() => _pressed = false),
        onTapCancel: () => setState(() => _pressed = false),
        onTap: widget.onPressed,
        child: AnimatedScale(
          scale: _pressed ? 0.95 : 1.0,
          duration: AppSpacing.stateChangeDuration,
          child: Container(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.gutterMd,
              vertical: 10,
            ),
            decoration: BoxDecoration(
              color: tokens.primaryButtonBg,
              borderRadius: BorderRadius.circular(AppSpacing.radiusDefault),
              border: Border.all(color: tokens.primaryButtonBorder),
              boxShadow: [
                BoxShadow(
                  color: tokens.primaryButtonBg.withValues(alpha: 0.28),
                  blurRadius: 14,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.mail_outline_rounded,
                  size: 16,
                  color: tokens.primaryButtonText,
                ),
                const SizedBox(width: AppSpacing.gutterSm),
                Text(
                  'Send Mail',
                  style: AppTypography.labelLg(color: tokens.primaryButtonText),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
