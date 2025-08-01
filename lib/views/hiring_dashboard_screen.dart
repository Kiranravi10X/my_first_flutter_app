import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:my_first_app/models/candidate.dart';
import 'package:my_first_app/models/job_posting.dart';
import 'package:my_first_app/viewmodels/hiring_view_model.dart';
import 'package:my_first_app/views/add_candidate_screen.dart';
import 'package:my_first_app/views/add_job_screen.dart';
import 'package:my_first_app/views/statistics_screen.dart';
import 'package:provider/provider.dart';

class HiringDashboardScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Hiring Dashboard', style: GoogleFonts.lato()),
        elevation: 0,
        backgroundColor: Colors.transparent,
        actions: [
          IconButton(
            icon: Icon(Icons.bar_chart),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => StatisticsScreen(),
                ),
              );
            },
          ),
        ],
      ),
      body: Consumer<HiringViewModel>(
        builder: (context, viewModel, child) {
          return ListView.builder(
            padding: EdgeInsets.all(16),
            itemCount: viewModel.jobs.length,
            itemBuilder: (context, index) {
              final job = viewModel.jobs[index];
              final candidates = viewModel.candidates
                  .where((c) => c.appliedPosition == job.title)
                  .toList();
              return Card(
                margin: EdgeInsets.only(bottom: 16),
                elevation: 4,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: ExpansionTile(
                  title: Text(job.title,
                      style: GoogleFonts.lato(fontWeight: FontWeight.bold)),
                  subtitle: Text(job.department, style: GoogleFonts.lato()),
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(job.description, style: GoogleFonts.lato()),
                          SizedBox(height: 8),
                          Text(
                              '${job.location} - ${job.salary}\nPosted on: ${job.datePosted.toLocal()}',
                              style:
                                  GoogleFonts.lato(color: Colors.grey[600])),
                          SizedBox(height: 16),
                          Text('Candidates',
                              style: GoogleFonts.lato(
                                  fontWeight: FontWeight.bold)),
                          ...candidates.map((candidate) => ListTile(
                                leading: CircleAvatar(
                                  backgroundImage: candidate.imageUrl != null
                                      ? NetworkImage(candidate.imageUrl!)
                                      : null,
                                  child: candidate.imageUrl == null
                                      ? Icon(Icons.person)
                                      : null,
                                ),
                                title: Text(candidate.name,
                                    style: GoogleFonts.lato()),
                                subtitle: Text(candidate.email,
                                    style: GoogleFonts.lato()),
                                trailing: Text(candidate.status,
                                    style: GoogleFonts.lato()),
                              )),
                          SizedBox(height: 16),
                          ElevatedButton.icon(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                      AddCandidateScreen(jobId: job.title),
                                ),
                              );
                            },
                            icon: Icon(Icons.add),
                            label: Text('Add Candidate',
                                style: GoogleFonts.lato()),
                            style: ElevatedButton.styleFrom(
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                          )
                        ],
                      ),
                    ),
                  ],
                ),
              ).animate().fade(duration: 500.ms, delay: (index * 100).ms).slideY();
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => AddJobScreen()),
          );
        },
        child: Icon(Icons.add),
      ).animate().scale(),
    );
  }
}
