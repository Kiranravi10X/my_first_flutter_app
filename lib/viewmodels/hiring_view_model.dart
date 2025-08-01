import 'package:flutter/foundation.dart';
import 'package:my_first_app/models/candidate.dart';
import '../models/job_posting.dart';

class HiringViewModel extends ChangeNotifier {
  List<JobPosting> _jobs = [];
  List<Candidate> _candidates = [];
  List<JobPosting> get jobs => _jobs;
  List<Candidate> get candidates => _candidates;

  void addCandidate(Candidate candidate) {
    _candidates.add(candidate);
    notifyListeners();
  }

  void addJob(JobPosting job) {
    _jobs.add(job);
    notifyListeners();
  }

  void initializeWithSampleData() {
    _jobs = [
      JobPosting(
        title: 'Senior Flutter Developer',
        description: 'Looking for experienced Flutter developer',
        department: 'Engineering',
        location: 'Remote',
        salary: '\$120,000 - \$150,000',
        datePosted: DateTime.now(),
      ),
      JobPosting(
        title: 'Product Manager',
        description: 'Experienced PM needed for our mobile team',
        department: 'Product',
        location: 'Hybrid',
        salary: '\$130,000 - \$160,000',
        datePosted: DateTime.now(),
      ),
    ];
    notifyListeners();
  }
}
