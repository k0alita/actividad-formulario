class JobOpportunity {
  final String jobTitle;
  final bool isRemote;
  final List<String> technologies;
  final double minSalary;
  final double maxSalary;

  JobOpportunity({
    required this.jobTitle,
    required this.isRemote,
    required this.technologies,
    required this.minSalary,
    required this.maxSalary,
  });

  String get remoteText => isRemote ? '100% Remote' : 'Presencial';

  String get experienceText => 'Experience in ${technologies.join(' - ')}';

  String get salaryText => 'Salary from ${minSalary.round()}k to ${maxSalary.round()}k';
}