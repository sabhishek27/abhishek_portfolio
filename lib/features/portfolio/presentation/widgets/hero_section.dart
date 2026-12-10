import 'package:flutter/material.dart';

import '../../../../core/constants/app_breakpoints.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/glass_container.dart';
import '../../../../core/widgets/kinetic_entrance.dart';
import '../../domain/entities/portfolio_profile.dart';

/// Responsive Hero section matching both desktop (2-column + 3D tilt portrait)
/// and mobile (stacked portrait card + 2-column CTAs) Stitch specs.
class HeroSection extends StatelessWidget {
  const HeroSection({
    required this.profile,
    required this.onContactPressed,
    required this.onProjectsPressed,
    super.key,
  });

  final PortfolioProfile profile;
  final VoidCallback onContactPressed;
  final VoidCallback onProjectsPressed;

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final isDesktop = AppBreakpoints.isDesktop(width);
    final isMobile = AppBreakpoints.isMobile(width);

    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(
          maxWidth: AppBreakpoints.desktopContentMaxWidth,
        ),
        child: Padding(
          padding: EdgeInsets.fromLTRB(
            isMobile ? AppSpacing.gutterMd : AppSpacing.gutterLg,
            isMobile ? AppSpacing.gutterLg : AppSpacing.section,
            isMobile ? AppSpacing.gutterMd : AppSpacing.gutterLg,
            isMobile ? AppSpacing.gutterLg : AppSpacing.section,
          ),
          child: isDesktop
              ? Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(
                      flex: 7,
                      child: _DesktopHeroIntro(
                        profile: profile,
                        onContactPressed: onContactPressed,
                        onProjectsPressed: onProjectsPressed,
                      ),
                    ),
                    const SizedBox(width: AppSpacing.gutterXl),
                    Expanded(
                      flex: 5,
                      child: KineticEntrance(
                        delay: const Duration(milliseconds: 180),
                        child: _DesktopPortraitCard(profile: profile),
                      ),
                    ),
                  ],
                )
              : _MobileHeroLayout(
                  profile: profile,
                  isMobile: isMobile,
                  onContactPressed: onContactPressed,
                  onProjectsPressed: onProjectsPressed,
                ),
        ),
      ),
    );
  }
}

class _DesktopHeroIntro extends StatelessWidget {
  const _DesktopHeroIntro({
    required this.profile,
    required this.onContactPressed,
    required this.onProjectsPressed,
  });

  final PortfolioProfile profile;
  final VoidCallback onContactPressed;
  final VoidCallback onProjectsPressed;

  @override
  Widget build(BuildContext context) {
    final tokens = context.portfolioTheme;

    return KineticEntrance(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: AppSpacing.gutterSm,
            runSpacing: AppSpacing.gutterSm,
            children: [
              _StatusBadgePill(
                label: profile.availabilityWebLabel,
                showPulseDot: true,
              ),
              _StatusBadgePill(
                label: profile.stackBadge,
                textColor: tokens.accentPrimary,
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.gutterLg),
          Text(
            profile.headline,
            style: AppTypography.displayLg(color: tokens.primaryText),
          ),
          const SizedBox(height: AppSpacing.gutterLg),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 620),
            child: Text(
              profile.webSummary,
              style: AppTypography.bodyLg(color: tokens.mutedText),
            ),
          ),
          const SizedBox(height: AppSpacing.gutterLg),
          Wrap(
            spacing: AppSpacing.gutterMd,
            runSpacing: AppSpacing.gutterSm,
            children: [
              _HeroPrimaryButton(
                key: const Key('hero_contact_cta'),
                icon: Icons.send_rounded,
                label: 'Send Message',
                onPressed: onContactPressed,
              ),
              _HeroSecondaryButton(
                key: const Key('hero_projects_cta'),
                label: 'Explore Projects',
                onPressed: onProjectsPressed,
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.gutterLg),
          KineticEntrance(
            delay: const Duration(milliseconds: 90),
            child: _MetricsStrip(
              metrics: profile.metrics,
              isMobile: false,
            ),
          ),
        ],
      ),
    );
  }
}

class _MobileHeroLayout extends StatelessWidget {
  const _MobileHeroLayout({
    required this.profile,
    required this.isMobile,
    required this.onContactPressed,
    required this.onProjectsPressed,
  });

  final PortfolioProfile profile;
  final bool isMobile;
  final VoidCallback onContactPressed;
  final VoidCallback onProjectsPressed;

  @override
  Widget build(BuildContext context) {
    final tokens = context.portfolioTheme;

    return KineticEntrance(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _StatusBadgePill(
            label: profile.availabilityMobileLabel,
            showPulseDot: true,
          ),
          const SizedBox(height: AppSpacing.gutterMd),
          FloatSlowMotion(
            amplitude: 4.0,
            child: GlassContainer(
              padding: const EdgeInsets.all(12),
              borderRadius: AppSpacing.radiusLg,
              child: Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                    child: Container(
                      width: 80,
                      height: 96,
                      color: tokens.glassSurfaceElevated,
                      child: _AvatarImage(
                        assetPath: profile.avatarAssetPath,
                        initials: profile.initials,
                      ),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.gutterMd),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'FLUTTER · DART · ANDROID',
                          style: AppTypography.labelMd(
                            color: tokens.accentPrimary,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          profile.name,
                          style: AppTypography.headlineSm(
                            color: tokens.primaryText,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '${profile.location} · ${profile.experienceYears}',
                          style: AppTypography.bodySm(
                            color: tokens.secondaryText,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.gutterMd),
          KineticEntrance(
            delay: const Duration(milliseconds: 90),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  profile.headline,
                  style: (isMobile
                      ? AppTypography.displayLgMobile(
                          color: tokens.primaryText,
                        )
                      : AppTypography.displayLg(color: tokens.primaryText)),
                ),
                const SizedBox(height: AppSpacing.gutterMd),
                Text(
                  profile.mobileSummary,
                  style: AppTypography.bodyMd(color: tokens.mutedText),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.gutterMd),
          KineticEntrance(
            delay: const Duration(milliseconds: 180),
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: _HeroPrimaryButton(
                        key: const Key('hero_contact_cta'),
                        icon: Icons.mail_outline_rounded,
                        label: 'Send Mail',
                        onPressed: onContactPressed,
                      ),
                    ),
                    const SizedBox(width: AppSpacing.gutterSm),
                    Expanded(
                      child: _HeroSecondaryButton(
                        key: const Key('hero_projects_cta'),
                        label: 'Projects',
                        onPressed: onProjectsPressed,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.gutterMd),
                _MetricsStrip(
                  metrics: profile.metrics,
                  isMobile: true,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _DesktopPortraitCard extends StatefulWidget {
  const _DesktopPortraitCard({required this.profile});

  final PortfolioProfile profile;

  @override
  State<_DesktopPortraitCard> createState() => _DesktopPortraitCardState();
}

class _DesktopPortraitCardState extends State<_DesktopPortraitCard> {
  Offset _tilt = Offset.zero;
  bool _hovering = false;

  @override
  Widget build(BuildContext context) {
    final tokens = context.portfolioTheme;
    final disableAnimations = MediaQuery.disableAnimationsOf(context);

    return MouseRegion(
      onEnter: (_) => setState(() => _hovering = true),
      onExit: (_) => setState(() {
        _hovering = false;
        _tilt = Offset.zero;
      }),
      onHover: (event) {
        if (disableAnimations) return;
        final box = context.findRenderObject() as RenderBox?;
        if (box == null || !box.hasSize) return;
        final local = box.globalToLocal(event.position);
        final x = (local.dx / box.size.width) - 0.5;
        final y = (local.dy / box.size.height) - 0.5;
        setState(() => _tilt = Offset(x, y));
      },
      child: AnimatedContainer(
        duration: AppSpacing.stateChangeDuration,
        transformAlignment: Alignment.center,
        transform: disableAnimations
            ? Matrix4.identity()
            : (Matrix4.identity()
              ..setEntry(3, 2, 0.0011)
              ..rotateY(_tilt.dx * 0.07)
              ..rotateX(-_tilt.dy * 0.07)),
        child: GlassContainer(
          borderRadius: AppSpacing.radiusLg,
          padding: const EdgeInsets.all(AppSpacing.gutterMd),
          borderColor:
              _hovering ? tokens.glassBorderHighlight : tokens.glassBorder,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                padding: const EdgeInsets.only(bottom: AppSpacing.gutterSm),
                margin: const EdgeInsets.only(bottom: AppSpacing.gutterSm),
                decoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(color: tokens.glassBorder),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Flexible(
                      child: Text(
                        'Clean Architecture',
                        overflow: TextOverflow.ellipsis,
                        style: AppTypography.labelMd(
                          color: tokens.secondaryText,
                        ),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.gutterSm),
                    Flexible(
                      child: Text(
                        'BLoC',
                        overflow: TextOverflow.ellipsis,
                        style: AppTypography.labelMd(
                          color: tokens.accentPrimary,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              AspectRatio(
                aspectRatio: 4 / 5,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                  child: Container(
                    color: tokens.glassSurfaceElevated,
                    child: _AvatarImage(
                      assetPath: widget.profile.avatarAssetPath,
                      initials: widget.profile.initials,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.gutterMd),
              FloatSlowMotion(
                amplitude: 6.0,
                child: GlassContainer(
                  borderRadius: AppSpacing.radiusMd,
                  padding: const EdgeInsets.all(AppSpacing.gutterMd),
                  backgroundColor: tokens.secondaryButtonBg,
                  child: Row(
                    children: [
                      Container(
                        width: 36,
                        height: 36,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: tokens.glassSurface,
                          borderRadius:
                              BorderRadius.circular(AppSpacing.radiusDefault),
                        ),
                        child: Icon(
                          Icons.devices_rounded,
                          size: 18,
                          color: tokens.accentPrimary,
                        ),
                      ),
                      const SizedBox(width: AppSpacing.gutterSm),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Flutter & Android',
                              style: AppTypography.labelLg(
                                color: tokens.primaryText,
                              ),
                            ),
                            Text(
                              'BLoC · Riverpod · Java',
                              style: AppTypography.bodySm(
                                color: tokens.secondaryText,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: tokens.glassSurface,
                          borderRadius:
                              BorderRadius.circular(AppSpacing.radiusFull),
                          border: Border.all(
                            color: tokens.accentPrimary.withValues(alpha: 0.4),
                          ),
                        ),
                        child: Text(
                          'HYDERABAD',
                          style: AppTypography.labelMd(
                            color: tokens.accentPrimary,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _AvatarImage extends StatelessWidget {
  const _AvatarImage({
    required this.assetPath,
    required this.initials,
  });

  final String assetPath;
  final String initials;

  @override
  Widget build(BuildContext context) {
    final tokens = context.portfolioTheme;
    return Image.asset(
      assetPath,
      fit: BoxFit.cover,
      alignment: Alignment.topCenter,
      errorBuilder: (context, error, stackTrace) {
        return Center(
          child: Text(
            initials,
            style: AppTypography.headlineLg(color: tokens.accentPrimary),
          ),
        );
      },
    );
  }
}

class _StatusBadgePill extends StatelessWidget {
  const _StatusBadgePill({
    required this.label,
    this.showPulseDot = false,
    this.textColor,
  });

  final String label;
  final bool showPulseDot;
  final Color? textColor;

  @override
  Widget build(BuildContext context) {
    final tokens = context.portfolioTheme;

    return GlassContainer(
      borderRadius: AppSpacing.radiusFull,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (showPulseDot) ...[
            Container(
              width: 8,
              height: 8,
              decoration: BoxDecoration(
                color: tokens.green ?? tokens.accentSecondary,
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: AppSpacing.gutterXs),
          ],
          Text(
            label,
            style: AppTypography.labelMd(
              color: textColor ?? tokens.primaryText,
            ),
          ),
        ],
      ),
    );
  }
}

class _MetricsStrip extends StatelessWidget {
  const _MetricsStrip({
    required this.metrics,
    required this.isMobile,
  });

  final List<MetricItem> metrics;
  final bool isMobile;

  @override
  Widget build(BuildContext context) {
    final tokens = context.portfolioTheme;

    return Container(
      padding: EdgeInsets.only(
        top: isMobile ? AppSpacing.gutterSm : AppSpacing.gutterMd,
      ),
      decoration: BoxDecoration(
        border: Border(
          top: BorderSide(color: tokens.glassBorder),
        ),
      ),
      child: Row(
        children: [
          for (var i = 0; i < metrics.length; i++) ...[
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    metrics[i].value,
                    style: (isMobile
                            ? AppTypography.headlineSm(
                                color: tokens.primaryText,
                              )
                            : AppTypography.headlineMd(
                                color: tokens.primaryText,
                              ))
                        .copyWith(
                      fontFeatures: const [FontFeature.tabularFigures()],
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    isMobile ? metrics[i].mobileLabel : metrics[i].webLabel,
                    style: AppTypography.bodySm(color: tokens.mutedText),
                  ),
                ],
              ),
            ),
            if (i != metrics.length - 1)
              const SizedBox(width: AppSpacing.gutterSm),
          ],
        ],
      ),
    );
  }
}

class _HeroPrimaryButton extends StatefulWidget {
  const _HeroPrimaryButton({
    required this.icon,
    required this.label,
    required this.onPressed,
    super.key,
  });

  final IconData icon;
  final String label;
  final VoidCallback onPressed;

  @override
  State<_HeroPrimaryButton> createState() => _HeroPrimaryButtonState();
}

class _HeroPrimaryButtonState extends State<_HeroPrimaryButton> {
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
              vertical: 13,
            ),
            decoration: BoxDecoration(
              color: tokens.primaryButtonBg,
              borderRadius: BorderRadius.circular(AppSpacing.radiusDefault),
              border: Border.all(color: tokens.primaryButtonBorder),
              boxShadow: [
                BoxShadow(
                  color: tokens.primaryButtonBg.withValues(alpha: 0.25),
                  blurRadius: 16,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(widget.icon, size: 18, color: tokens.primaryButtonText),
                  const SizedBox(width: AppSpacing.gutterSm),
                  Text(
                    widget.label,
                    style: AppTypography.labelLg(
                      color: tokens.primaryButtonText,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _HeroSecondaryButton extends StatefulWidget {
  const _HeroSecondaryButton({
    required this.label,
    required this.onPressed,
    super.key,
  });

  final String label;
  final VoidCallback onPressed;

  @override
  State<_HeroSecondaryButton> createState() => _HeroSecondaryButtonState();
}

class _HeroSecondaryButtonState extends State<_HeroSecondaryButton> {
  bool _hovering = false;
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final tokens = context.portfolioTheme;
    return MouseRegion(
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
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.gutterLg,
              vertical: 13,
            ),
            decoration: BoxDecoration(
              color: tokens.secondaryButtonBg,
              borderRadius: BorderRadius.circular(AppSpacing.radiusDefault),
              border: Border.all(
                color: _hovering
                    ? tokens.glassBorderHighlight
                    : tokens.glassBorder,
              ),
            ),
            child: Center(
              child: Text(
                widget.label,
                style: AppTypography.labelLg(color: tokens.secondaryButtonText),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
