import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import '../bloc/app_cubit.dart';
import '../models/job_model.dart';

class JobDetailScreen extends StatelessWidget {
  final Job job;
  const JobDetailScreen({super.key, required this.job});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1E1E1E),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
              child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                IconButton(icon: const Icon(Icons.arrow_back, color: Colors.white), onPressed: () => context.read<AppCubit>().goBack()),
                Text("Job Details", style: GoogleFonts.poppins(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w600)),
                const CircleAvatar(radius: 20, backgroundColor: Colors.grey, child: Icon(Icons.person, color: Colors.white)),
              ]),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: Column(children: [
                  Container(
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(color: const Color(0xFFFFCC00), borderRadius: BorderRadius.circular(30)),
                    child: Column(children: [
                      Row(children: [
                        Container(padding: const EdgeInsets.all(10), decoration: BoxDecoration(color: Colors.black, borderRadius: BorderRadius.circular(12)), child: Icon(job.icon, color: Colors.white)),
                        const SizedBox(width: 16),
                        Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                          Text(job.title, style: GoogleFonts.poppins(color: Colors.black, fontSize: 20, fontWeight: FontWeight.bold)),
                          Text(job.company, style: GoogleFonts.poppins(color: Colors.black87, fontSize: 16)),
                        ]),
                      ]),
                      const SizedBox(height: 24),
                      Row(mainAxisAlignment: MainAxisAlignment.spaceAround, children: [
                        _tag(job.location, Icons.location_on), _tag(job.experience, Icons.work), _tag(job.type, Icons.timer),
                      ]),
                      const SizedBox(height: 24),
                      Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                        Text(job.postedTime, style: GoogleFonts.poppins(color: Colors.black54, fontSize: 13)),
                        Text(job.salary, style: GoogleFonts.poppins(color: Colors.black, fontSize: 20, fontWeight: FontWeight.bold)),
                      ])
                    ]),
                  ),
                  const SizedBox(height: 24),
                  _header("Job Description", Icons.edit),
                  const SizedBox(height: 12),
                  Text(job.description, style: GoogleFonts.poppins(color: Colors.grey, fontSize: 14, height: 1.5)),
                  const SizedBox(height: 24),
                  _header("Skills & Requirements", Icons.check_circle_outline),
                  const SizedBox(height: 12),
                  _bullet("3 years experience"),
                  _bullet("Degree in Computer Science, Psychology, or Design."),
                  _bullet("Proficiency in User Personas and Analysis."),
                ]),
              ),
            ),
            Container(
              padding: const EdgeInsets.all(24),
              child: Row(children: [
                Container(width: 60, height: 60, decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20)), child: const Icon(Icons.bookmark_border, color: Colors.black)),
                const SizedBox(width: 16),
                Expanded(
                  child: Container(
                    height: 60,
                    decoration: BoxDecoration(color: const Color(0xFF554AFF), borderRadius: BorderRadius.circular(20)),
                    child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                      Text("Apply Now", style: GoogleFonts.poppins(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w600)),
                      const SizedBox(width: 8),
                      const Icon(Icons.arrow_forward, color: Colors.white),
                    ]),
                  ),
                ),
              ]),
            ),
          ],
        ),
      ),
    );
  }

  Widget _header(String title, IconData icon) {
    return Row(children: [
      Container(padding: const EdgeInsets.all(8), decoration: BoxDecoration(color: Colors.white.withOpacity(0.1), borderRadius: BorderRadius.circular(10)), child: Icon(icon, color: Colors.grey, size: 20)),
      const SizedBox(width: 12),
      Text(title, style: GoogleFonts.poppins(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w600)),
    ]);
  }

  Widget _tag(String text, IconData icon) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(color: Colors.black.withOpacity(0.1), borderRadius: BorderRadius.circular(20)),
      child: Row(children: [Icon(icon, size: 16, color: Colors.black87), const SizedBox(width: 4), Text(text, style: GoogleFonts.poppins(color: Colors.black87, fontSize: 12))]),
    );
  }

  Widget _bullet(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0, left: 12),
      child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const Padding(padding: EdgeInsets.only(top: 6.0), child: Icon(Icons.circle, size: 6, color: Colors.grey)),
        const SizedBox(width: 12),
        Expanded(child: Text(text, style: GoogleFonts.poppins(color: Colors.grey, fontSize: 14))),
      ]),
    );
  }
}