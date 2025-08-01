class Candidate {
  final String id;
  final String name;
  final String email;
  final String phone;
  final String experience;
  final String skills;
  final String? imageUrl;
  final String appliedPosition;
  final DateTime applicationDate;
  final String status; // 'Applied', 'Screening', 'Interview', 'Offered', 'Rejected'

  Candidate({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.experience,
    required this.skills,
    this.imageUrl,
    required this.appliedPosition,
    required this.applicationDate,
    required this.status,
  });
}
