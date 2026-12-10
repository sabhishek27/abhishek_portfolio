/// Navigation sections across the portfolio.
enum PortfolioSection {
  top('top', 'Home', '00 Home'),
  experience('experience', 'Experience', '01 Experience'),
  projects('projects', 'Projects', '02 Projects'),
  skills('skills', 'Skills', '03 Skills'),
  contact('contact', 'Contact', '04 Send Mail');

  const PortfolioSection(this.id, this.webLabel, this.mobileLabel);

  final String id;
  final String webLabel;
  final String mobileLabel;

  static PortfolioSection? fromQuery(String? value) {
    if (value == null) return null;
    for (final section in PortfolioSection.values) {
      if (section.id == value) return section;
    }
    return null;
  }
}

/// Filter categories for featured projects.
enum ProjectCategory {
  all('all', 'All Builds', 'All'),
  fintech('fintech', 'Banking & FinTech', 'FinTech'),
  ops('ops', 'Healthcare & Ops', 'Health & Ops'),
  android('android', 'Native Android', 'Android');

  const ProjectCategory(this.id, this.webLabel, this.mobileLabel);

  final String id;
  final String webLabel;
  final String mobileLabel;
}
