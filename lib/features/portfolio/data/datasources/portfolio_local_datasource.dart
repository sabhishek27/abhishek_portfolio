import '../../domain/entities/experience_item.dart';
import '../../domain/entities/portfolio_bundle.dart';
import '../../domain/entities/portfolio_profile.dart';
import '../../domain/entities/project_category.dart';
import '../../domain/entities/project_item.dart';
import '../../domain/entities/skill_group.dart';

/// Local data source holding structured portfolio data from the Stitch design.
abstract interface class PortfolioLocalDataSource {
  Future<PortfolioBundle> fetchPortfolioBundle();
  Future<String> queueContactMessage(ContactMessage message);
}

class PortfolioLocalDataSourceImpl implements PortfolioLocalDataSource {
  const PortfolioLocalDataSourceImpl();

  static const String _targetEmail = 'sanga.abhishek456@gmail.com';

  @override
  Future<PortfolioBundle> fetchPortfolioBundle() async {
    return const PortfolioBundle(
      profile: PortfolioProfile(
        initials: 'AS',
        name: 'Abhishek Sanga',
        role: 'Flutter Engineer',
        webTag: 'Flutter Developer',
        availabilityWebLabel: 'Available for Flutter Roles',
        availabilityMobileLabel: 'Open to Flutter Roles',
        stackBadge: 'Flutter · Dart · Android',
        headline: 'Building resilient Flutter & mobile apps at scale.',
        webSummary:
            "I'm Abhishek Sanga, a Mobile Application Engineer with 6.6 years of experience delivering cross-platform Flutter and native Android apps across FinTech, Incident management, Healthcare, and Logistics.",
        mobileSummary:
            'Clean Architecture, BLoC, Riverpod, and Native Android apps across FinTech, Incident management, Healthcare, and Logistics.',
        location: 'Hyderabad, India',
        experienceYears: '6.6 yrs',
        email: _targetEmail,
        phone: '+91 7893839493',
        timezone: 'Hyderabad, India (IST)',
        avatarAssetPath: 'assets/images/profile.jpg',
        metrics: [
          MetricItem(
            value: '6.6 yrs',
            webLabel: 'Mobile Production',
            mobileLabel: 'Experience',
          ),
          MetricItem(
            value: '8 apps',
            webLabel: 'Flutter & Android',
            mobileLabel: 'Shipped',
          ),
          MetricItem(
            value: '+30%',
            webLabel: 'App Performance',
            mobileLabel: 'Perf Gain',
          ),
        ],
        tickerItems: [
          'FLUTTER SDK',
          'DART & CORE JAVA',
          'CLEAN ARCHITECTURE',
          'BLOC & RIVERPOD',
          'REST APIS & WEBSOCKETS',
          'HIVE & SQFLITE',
          'AGORA & PUSHER',
          'CODEMAGIC & FASTLANE',
        ],
      ),
      experiences: [
        ExperienceItem(
          id: 'accenture',
          roleTitle: 'Packaged App Development Senior Analyst',
          company: 'Accenture',
          period: 'Sep 2024 — Oct 2026',
          location: 'Hyderabad',
          description:
              'Developed and enhanced mobile banking and trading application features, focusing on secure, reliable, user-centric experiences, API integrations, and production quality across cross-functional teams.',
          tags: ['Flutter SDK', 'Mobile Banking', 'Trading APIs'],
          defaultExpanded: true,
        ),
        ExperienceItem(
          id: 'thrymr',
          roleTitle: 'Senior Software Developer',
          company: 'Thrymr Software',
          period: 'Jul 2019 — Jan 2024',
          location: 'Hyderabad',
          description:
              'Built cross-platform Flutter and native Android (Java) apps with Clean Architecture, BLoC, Riverpod, Provider, Hive/SQFlite persistence, WebSockets, and Agora video; mentored 3 junior developers.',
          tags: ['BLoC / Riverpod', 'Java / Android', 'Hive & SQFlite'],
        ),
        ExperienceItem(
          id: 'achievements',
          roleTitle: 'Achievements',
          company: '',
          period: 'Jul 2019 - Present',
          location: 'Hyderabad, India',
          description:
              'Improved app performance by 30%, reduced production crash rates by 25%, mentored 3 junior engineers, and shipped 8 mobile applications. B.Tech. in Civil Engineering, VJIT College (2018).',
          tags: ['+30% Performance', '-25% Crash Rate', 'Codemagic & Fastlane'],
        ),
      ],
      projects: [
        ProjectItem(
          id: 'intesa-sanpaolo-web',
          title: 'Intesa Sanpaolo Petal',
          domainLabel: 'BANKING · FLUTTER-WEB',
          statusBadge: 'Accenture · Live',
          meta: 'Banking . Flutter Web · Flutter SDK · Accenture',
          shortDescription:
              'Web banking app for secure everyday banking.',
          fullDescription:
              "Web banking and digital trading platform for one of Europe's largest banking groups. Supports everyday banking, account management, stocks, ETFs, derivatives, and currency trading.",
          metricsBanner:
              'Accenture Production · Banking · Cross-Platform Flutter',
          stack: [
            'Flutter SDK',
            'Dart',
            'RESTful APIs',
            'Clean Architecture',
            'Secure Auth',
            'Redux'
          ],
          highlights: [
            'Developed and enhanced web banking workflows',
            'Integrated secure financial APIs for real-time market and account data',
            'Collaborated with cross-functional teams to maintain production reliability',
          ],
          category: ProjectCategory.fintech,
          iconType: ProjectIconType.banking,
        ),
        ProjectItem(
          id: 'intesa-sanpaolo',
          title: 'Intesa Sanpaolo Petal Trading',
          domainLabel: 'TRADING · FLUTTER-MOBILE',
          statusBadge: 'Accenture',
          meta: 'Trading · Flutter SDK · Accenture',
          shortDescription:
          'Mobile trading app for stocks, ETFs, derivatives, and secure everyday banking.',
          fullDescription:
          "Mobile digital trading platform for one of Europe's largest banking groups. Supports everyday stocks, ETFs, derivatives, and currency trading.",
          metricsBanner:
          'Accenture Production · Banking & Trading · Cross-Platform Flutter',
          stack: [
            'Flutter SDK',
            'Dart',
            'RESTful APIs',
            'Clean Architecture',
            'Secure Auth',
          ],
          highlights: [
            'Developed and enhanced mobile trading workflows',
            'Integrated secure financial APIs for real-time market and account data',
            'Collaborated with cross-functional teams to maintain production reliability',
          ],
          category: ProjectCategory.fintech,
          iconType: ProjectIconType.banking,
        ),
        ProjectItem(
          id: 'squadcast',
          title: 'Squadcast Incident App',
          domainLabel: 'INCIDENT OPS · FLUTTER',
          statusBadge: 'Live Production',
          meta: 'Flutter Incident Ops · Riverpod · Pusher · Hive',
          shortDescription:
              'On-call incident response app with Pusher real-time notes, Hive storage, and OneSignal alerts.',
          fullDescription:
              'Mobile incident management companion built in Flutter for on-call engineering teams. Features real-time Pusher incident notes, offline Hive caching, Sentry diagnostics, and OneSignal alerts.',
          metricsBanner:
              'Real-time Pusher · Offline Hive Cache · Sentry & Mixpanel',
          stack: [
            'Flutter',
            'Riverpod',
            'Pusher',
            'Hive',
            'Sentry',
            'Mixpanel',
            'OneSignal',
          ],
          highlights: [
            'Implemented real-time incident note synchronization with Pusher',
            'Built offline-resilient local storage using Hive and Riverpod',
            'Integrated Sentry error tracking, Mixpanel analytics, and OneSignal push alerts',
          ],
          category: ProjectCategory.ops,
          iconType: ProjectIconType.incident,
          usesSecondaryAccent: true,
        ),
        ProjectItem(
          id: 'hospital-management',
          title: 'Hospital Management System',
          domainLabel: 'HEALTHCARE · FLUTTER',
          statusBadge: '4 Hospital Apps',
          meta: 'Healthcare · Agora Video · WebSockets',
          shortDescription:
              'Multi-hospital Flutter suite (Hegde, Lotus, Gautam Neuro) with Agora video & role dashboards.',
          fullDescription:
              'Comprehensive healthcare suite powering Hegde, Healers@Hegde, Healers@Lotus, and Gautam Neuro. Delivers role-based dashboards for patients, doctors, admins, and receptionists with Agora video consultations.',
          metricsBanner:
              '4 Hospital Suites · Agora Video · Role-Based Dashboards',
          stack: [
            'Flutter',
            'BLoC',
            'Agora SDK',
            'WebSockets',
            'Firebase Auth',
            'SQFlite',
          ],
          highlights: [
            'Built role-based views for patients, doctors, admins, and receptionists',
            'Integrated Agora SDK for live tele-health video consultations',
            'Enabled real-time appointment and status updates via WebSockets',
          ],
          category: ProjectCategory.ops,
          iconType: ProjectIconType.healthcare,
        ),
        ProjectItem(
          id: 'inspirage-dynamind',
          title: 'Inspirage & Dynamind',
          domainLabel: 'NATIVE ANDROID · JAVA',
          statusBadge: 'Logistics & EdTech',
          meta: 'Native Android · Core Java · Logistics & EdTech',
          shortDescription:
              'Oracle OTM logistics shipment tracker and AI exam-prep platform built in Core Java.',
          fullDescription:
              'Native Android applications built in Core Java: Inspirage integrates Oracle Transportation Management (OTM) for shipment tracking and driver updates, while Dynamind delivers AI-powered exam preparation.',
          metricsBanner:
              'Oracle OTM Integration · Google Maps Tracking · AI Exam Prep',
          stack: [
            'Core Java',
            'Native Android',
            'Oracle OTM',
            'SQLite',
            'Room DB',
            'Google Maps API',
          ],
          highlights: [
            'Integrated Oracle OTM for real-time shipment tracking and vehicle management',
            'Built driver status workflows with Google Maps API and Room persistence',
            'Engineered Dynamind interactive assessment modules for AI exam preparation',
          ],
          category: ProjectCategory.android,
          iconType: ProjectIconType.logistics,
          usesSecondaryAccent: true,
        ),
      ],
      skillGroups: [
        SkillGroup(
          id: 'core-state',
          title: 'Core & State',
          proficiency: 0.96,
          skills: [
            'Dart',
            'Flutter SDK',
            'Core Java',
            'BLoC',
            'Riverpod / Provider',
          ],
        ),
        SkillGroup(
          id: 'data-realtime',
          title: 'Data & Real-Time',
          proficiency: 0.94,
          skills: [
            'Clean Architecture',
            'RESTful APIs',
            'WebSockets',
            'Hive / SQFlite',
            'Firebase Auth',
          ],
        ),
        SkillGroup(
          id: 'sdks-cicd',
          title: 'SDKs & CI/CD',
          proficiency: 0.90,
          skills: [
            'Agora SDK',
            'Pusher / OneSignal',
            'Google Maps API',
            'Sentry / Mixpanel',
            'Codemagic / Fastlane',
          ],
        ),
      ],
    );
  }

  @override
  Future<String> queueContactMessage(ContactMessage message) async {
    final sender = message.name.isEmpty ? 'friend' : message.name;
    return 'Message queued for $_targetEmail. Thanks, $sender!';
  }
}
