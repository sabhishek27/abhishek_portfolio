import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/app_breakpoints.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/glass_container.dart';
import '../../domain/entities/portfolio_bundle.dart';
import '../../domain/entities/portfolio_profile.dart';
import '../bloc/contact_bloc.dart';
import '../bloc/contact_event.dart';
import '../bloc/contact_state.dart';

/// 04 SEND MAIL — Direct contact info card with copy-email and validated form.
class ContactSection extends StatefulWidget {
  const ContactSection({required this.profile, super.key});

  final PortfolioProfile profile;

  @override
  State<ContactSection> createState() => _ContactSectionState();
}

class _ContactSectionState extends State<ContactSection> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _subjectController = TextEditingController();
  final _bodyController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _subjectController.dispose();
    _bodyController.dispose();
    super.dispose();
  }

  void _submit() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    context.read<ContactBloc>().add(
          SubmitContactRequested(
            ContactMessage(
              name: _nameController.text,
              email: _emailController.text,
              subject: _subjectController.text,
              body: _bodyController.text,
            ),
          ),
        );
  }

  Future<void> _copyEmail() async {
    await Clipboard.setData(ClipboardData(text: widget.profile.email));
    if (!mounted) return;
    final bloc = context.read<ContactBloc>();
    bloc.add(const CopyEmailRequested());
    Future<void>.delayed(const Duration(milliseconds: 1800), () {
      if (mounted) {
        bloc.add(const ResetCopyEmailBadge());
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final tokens = context.portfolioTheme;
    final width = MediaQuery.sizeOf(context).width;
    final isDesktop = AppBreakpoints.isDesktop(width);
    final isMobile = AppBreakpoints.isMobile(width);

    final infoColumn = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Text(
        //   '04 SEND MAIL',
        //   style: AppTypography.labelMd(color: tokens.accentPrimary),
        // ),
        const SizedBox(height: AppSpacing.gutterSm),
        Text(
          isMobile ? 'Get in Touch' : "Let's build your next mobile app.",
          style: isMobile
              ? AppTypography.headlineLgMobile(color: tokens.primaryText)
              : AppTypography.headlineLg(color: tokens.primaryText),
        ),
        const SizedBox(height: AppSpacing.gutterSm),
        ...[
          Text(
            'Send a direct message for senior Flutter or mobile engineering roles, banking/FinTech builds, or architecture consulting.',
            style: AppTypography.bodyMd(color: tokens.mutedText),
          ),
          const SizedBox(height: AppSpacing.gutterLg),
          BlocBuilder<ContactBloc, ContactState>(
            buildWhen: (prev, curr) => prev.copiedEmail != curr.copiedEmail,
            builder: (context, state) {
              return GlassContainer(
                borderRadius: AppSpacing.radiusMd,
                padding: const EdgeInsets.all(AppSpacing.gutterLg),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'DIRECT EMAIL',
                                style: AppTypography.labelMd(
                                  color: tokens.secondaryText,
                                ),
                              ),
                              const SizedBox(height: 4),
                              SelectableText(
                                widget.profile.email,
                                style: AppTypography.labelLg(
                                  color: tokens.primaryText,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: AppSpacing.gutterSm),
                        InkWell(
                          key: const Key('copy_email_button'),
                          borderRadius: BorderRadius.circular(
                            AppSpacing.radiusDefault,
                          ),
                          onTap: _copyEmail,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 8,
                            ),
                            decoration: BoxDecoration(
                              color: tokens.secondaryButtonBg,
                              borderRadius: BorderRadius.circular(
                                AppSpacing.radiusDefault,
                              ),
                              border: Border.all(color: tokens.glassBorder),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  state.copiedEmail
                                      ? Icons.check_rounded
                                      : Icons.content_copy_rounded,
                                  size: 15,
                                  color: tokens.primaryText,
                                ),
                                const SizedBox(width: AppSpacing.gutterXs),
                                Text(
                                  state.copiedEmail ? 'Copied' : 'Copy',
                                  style: AppTypography.labelMd(
                                    color: tokens.primaryText,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.gutterMd),
                    Row(
                      children: [
                        Icon(
                          Icons.call_outlined,
                          size: 16,
                          color: tokens.accentPrimary,
                        ),
                        const SizedBox(width: AppSpacing.gutterSm),
                        Expanded(
                          child: Text(
                            '${widget.profile.phone} · ${widget.profile.timezone}',
                            style: AppTypography.bodySm(
                              color: tokens.secondaryText,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              );
            },
          ),
        ],
        /*if (isMobile)
          Text(
            '${widget.profile.email} · ${widget.profile.phone}',
            style: AppTypography.bodySm(color: tokens.mutedText),
          )
        else ...[
          Text(
            'Send a direct message for senior Flutter or mobile engineering roles, banking/FinTech builds, or architecture consulting.',
            style: AppTypography.bodyMd(color: tokens.mutedText),
          ),
          const SizedBox(height: AppSpacing.gutterLg),
          BlocBuilder<ContactBloc, ContactState>(
            buildWhen: (prev, curr) => prev.copiedEmail != curr.copiedEmail,
            builder: (context, state) {
              return GlassContainer(
                borderRadius: AppSpacing.radiusMd,
                padding: const EdgeInsets.all(AppSpacing.gutterLg),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'DIRECT EMAIL',
                                style: AppTypography.labelMd(
                                  color: tokens.secondaryText,
                                ),
                              ),
                              const SizedBox(height: 4),
                              SelectableText(
                                widget.profile.email,
                                style: AppTypography.labelLg(
                                  color: tokens.primaryText,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: AppSpacing.gutterSm),
                        InkWell(
                          key: const Key('copy_email_button'),
                          borderRadius: BorderRadius.circular(
                            AppSpacing.radiusDefault,
                          ),
                          onTap: _copyEmail,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 8,
                            ),
                            decoration: BoxDecoration(
                              color: tokens.secondaryButtonBg,
                              borderRadius: BorderRadius.circular(
                                AppSpacing.radiusDefault,
                              ),
                              border: Border.all(color: tokens.glassBorder),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  state.copiedEmail
                                      ? Icons.check_rounded
                                      : Icons.content_copy_rounded,
                                  size: 15,
                                  color: tokens.primaryText,
                                ),
                                const SizedBox(width: AppSpacing.gutterXs),
                                Text(
                                  state.copiedEmail ? 'Copied' : 'Copy',
                                  style: AppTypography.labelMd(
                                    color: tokens.primaryText,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.gutterMd),
                    Row(
                      children: [
                        Icon(
                          Icons.call_outlined,
                          size: 16,
                          color: tokens.accentPrimary,
                        ),
                        const SizedBox(width: AppSpacing.gutterSm),
                        Expanded(
                          child: Text(
                            '${widget.profile.phone} · ${widget.profile.timezone}',
                            style: AppTypography.bodySm(
                              color: tokens.secondaryText,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              );
            },
          ),
        ],*/
      ],
    );

    final formCard = BlocConsumer<ContactBloc, ContactState>(
      listener: (context, state) {
        if (state.status == ContactStatus.submitted) {
          _formKey.currentState?.reset();
          _nameController.clear();
          _emailController.clear();
          _subjectController.clear();
          _bodyController.clear();
        }
      },
      builder: (context, state) {
        return GlassContainer(
          borderRadius: AppSpacing.radiusMd,
          padding: EdgeInsets.all(
            isMobile ? AppSpacing.gutterMd : AppSpacing.gutterXl,
          ),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (isMobile) ...[
                  _LabeledField(
                    label: 'Your Name',
                    child: TextFormField(
                      key: const Key('contact_name_field'),
                      controller: _nameController,
                      style: AppTypography.bodyMd(color: tokens.primaryText),
                      decoration: const InputDecoration(
                        hintText: 'First Last',
                      ),
                      validator: (value) =>
                          (value == null || value.trim().isEmpty)
                              ? 'Please enter your name'
                              : null,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.gutterSm),
                  _LabeledField(
                    label: 'Email',
                    child: TextFormField(
                      key: const Key('contact_email_field'),
                      controller: _emailController,
                      keyboardType: TextInputType.emailAddress,
                      style: AppTypography.bodyMd(color: tokens.primaryText),
                      decoration: const InputDecoration(
                        hintText: 'abc@company.dev',
                      ),
                      validator: _validateEmail,
                    ),
                  ),
                ] else ...[
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: _LabeledField(
                          label: 'Your Name',
                          child: TextFormField(
                            key: const Key('contact_name_field'),
                            controller: _nameController,
                            style: AppTypography.bodyMd(
                              color: tokens.primaryText,
                            ),
                            decoration: const InputDecoration(
                              hintText: 'First Last',
                            ),
                            validator: (value) =>
                                (value == null || value.trim().isEmpty)
                                    ? 'Please enter your name'
                                    : null,
                          ),
                        ),
                      ),
                      const SizedBox(width: AppSpacing.gutterMd),
                      Expanded(
                        child: _LabeledField(
                          label: 'Email Address',
                          child: TextFormField(
                            key: const Key('contact_email_field'),
                            controller: _emailController,
                            keyboardType: TextInputType.emailAddress,
                            style: AppTypography.bodyMd(
                              color: tokens.primaryText,
                            ),
                            decoration: InputDecoration(
                              hintText: 'abc@company.dev',
                              prefixIcon: Icon(
                                Icons.alternate_email_rounded,
                                size: 18,
                                color: tokens.secondaryText,
                              ),
                            ),
                            validator: _validateEmail,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.gutterMd),
                  _LabeledField(
                    label: 'Subject',
                    child: TextFormField(
                      key: const Key('contact_subject_field'),
                      controller: _subjectController,
                      style: AppTypography.bodyMd(color: tokens.primaryText),
                      decoration: const InputDecoration(
                        hintText: 'Senior Flutter Role / Mobile Architecture',
                      ),
                    ),
                  ),
                ],
                SizedBox(
                  height: isMobile ? AppSpacing.gutterSm : AppSpacing.gutterMd,
                ),
                _LabeledField(
                  label: 'Message',
                  child: TextFormField(
                    key: const Key('contact_message_field'),
                    controller: _bodyController,
                    maxLines: isMobile ? 3 : 4,
                    style: AppTypography.bodyMd(color: tokens.primaryText),
                    decoration: InputDecoration(
                      hintText: isMobile
                          ? 'Tell me about your Flutter or mobile engineering role...'
                          : 'Share your timeline, target platforms (iOS, Android, Web), or role details...',
                    ),
                    validator: (value) =>
                        (value == null || value.trim().isEmpty)
                            ? 'Please enter a message'
                            : null,
                  ),
                ),
                const SizedBox(height: AppSpacing.gutterMd),
                if (state.statusMessage != null) ...[
                  Text(
                    state.statusMessage!,
                    key: const Key('contact_status_message'),
                    style: AppTypography.bodySm(
                      color: state.status == ContactStatus.failure
                          ? Theme.of(context).colorScheme.error
                          : tokens.accentPrimary,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.gutterSm),
                ],
                Align(
                  alignment:
                      isMobile ? Alignment.center : Alignment.centerRight,
                  child: SizedBox(
                    width: isMobile ? double.infinity : null,
                    child: InkWell(
                      key: const Key('send_mail_submit_button'),
                      borderRadius: BorderRadius.circular(
                        AppSpacing.radiusDefault,
                      ),
                      onTap: state.status == ContactStatus.submitting
                          ? null
                          : _submit,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppSpacing.gutterLg,
                          vertical: 13,
                        ),
                        decoration: BoxDecoration(
                          color: tokens.primaryButtonBg,
                          borderRadius: BorderRadius.circular(
                            AppSpacing.radiusDefault,
                          ),
                          border: Border.all(color: tokens.primaryButtonBorder),
                          boxShadow: [
                            BoxShadow(
                              color: tokens.primaryButtonBg.withValues(
                                alpha: 0.25,
                              ),
                              blurRadius: 14,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Row(
                          mainAxisSize:
                              isMobile ? MainAxisSize.max : MainAxisSize.min,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.send_rounded,
                              size: 16,
                              color: tokens.primaryButtonText,
                            ),
                            const SizedBox(width: AppSpacing.gutterSm),
                            Text(
                              'Send Message',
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
              ],
            ),
          ),
        );
      },
    );

    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(
          maxWidth: AppBreakpoints.desktopContentMaxWidth,
        ),
        child: Container(
          decoration: BoxDecoration(
            border: Border(
              top: BorderSide(color: tokens.glassBorder),
            ),
          ),
          padding: EdgeInsets.symmetric(
            horizontal: isMobile ? AppSpacing.gutterMd : AppSpacing.gutterLg,
            vertical: isMobile ? AppSpacing.gutterLg : AppSpacing.section,
          ),
          child: isDesktop
              ? Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(flex: 5, child: infoColumn),
                    const SizedBox(width: AppSpacing.gutterXl),
                    //Expanded(flex: 7, child: formCard),
                  ],
                )
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    infoColumn,
                    const SizedBox(height: AppSpacing.gutterMd),
                    //formCard,
                  ],
                ),
        ),
      ),
    );
  }

  String? _validateEmail(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Please enter your email';
    }
    final pattern = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');
    if (!pattern.hasMatch(value.trim())) {
      return 'Please enter a valid email address';
    }
    return null;
  }
}

class _LabeledField extends StatelessWidget {
  const _LabeledField({required this.label, required this.child});

  final String label;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final tokens = context.portfolioTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: AppTypography.labelMd(color: tokens.primaryText)),
        const SizedBox(height: AppSpacing.gutterXs),
        child,
      ],
    );
  }
}
