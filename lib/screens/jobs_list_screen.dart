import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import '../bloc/app_cubit.dart';
import '../models/job_model.dart';

class JobsListScreen extends StatelessWidget {
  const JobsListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final jobs = Job.dummyJobs;
    return Scaffold(
      backgroundColor: const Color(0xFF1E1E1E),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text("Hello Shahin 👋", style: GoogleFonts.poppins(color: Colors.white, fontSize: 16)),
                    Text("Find Jobs", style: GoogleFonts.poppins(color: Colors.white, fontSize: 32, fontWeight: FontWeight.bold)),
                  ]),
                  const CircleAvatar(radius: 24, backgroundColor: Colors.grey, child: Icon(Icons.person, color: Colors.white)),
                ],
              ),
              const SizedBox(height: 20),
              SingleChildScrollView(scrollDirection: Axis.horizontal, child: Row(children: [
                _buildFilterChip("Discover", true),
                _buildFilterChip("Saved", false),
                _buildFilterChip("Applied", false),
              ])),
              const SizedBox(height: 20),
              TextField(
                style: const TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  hintText: "Search for company or roles...",
                  hintStyle: const TextStyle(color: Colors.grey),
                  prefixIcon: const Icon(Icons.search, color: Colors.grey),
                  filled: true,
                  fillColor: const Color(0xFF2C2C2C),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none),
                ),
              ),
              const SizedBox(height: 20),
              Expanded(
                child: ListView.separated(
                  itemCount: jobs.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 16),
                  itemBuilder: (ctx, idx) => _buildJobCard(context, jobs[idx]),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFilterChip(String label, bool isSelected) {
    return Container(
      margin: const EdgeInsets.only(right: 12),
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
      decoration: BoxDecoration(color: isSelected ? const Color(0xFF554AFF) : const Color(0xFF2C2C2C), borderRadius: BorderRadius.circular(30)),
      child: Text(label, style: GoogleFonts.poppins(color: isSelected ? Colors.white : Colors.grey, fontWeight: FontWeight.w500)),
    );
  }

  Widget _buildJobCard(BuildContext context, Job job) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(color: job.cardColor, borderRadius: BorderRadius.circular(24)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          Row(children: [
            Container(padding: const EdgeInsets.all(8), decoration: BoxDecoration(color: job.logoBgColor, borderRadius: BorderRadius.circular(12)), child: Icon(job.icon, color: Colors.black)),
            const SizedBox(width: 12),
            Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(job.title, style: GoogleFonts.poppins(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
              Text(job.company, style: GoogleFonts.poppins(color: Colors.white70, fontSize: 14)),
            ]),
          ]),
          GestureDetector(
            onTap: () => context.read<AppCubit>().selectJob(job),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(color: Colors.white.withOpacity(0.2), borderRadius: BorderRadius.circular(20)),
              child: Row(children: [Text("View", style: GoogleFonts.poppins(color: Colors.white)), const SizedBox(width: 4), const Icon(Icons.arrow_outward, color: Colors.white, size: 16)]),
            ),
          ),
        ]),
        const SizedBox(height: 20),
        Row(children: [_buildTag(job.location), const SizedBox(width: 8), _buildTag(job.type)]),
        const SizedBox(height: 20),
        Text(job.description, maxLines: 2, overflow: TextOverflow.ellipsis, style: GoogleFonts.poppins(color: Colors.white.withOpacity(0.9), fontSize: 13)),
        const SizedBox(height: 20),
        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          Text(job.postedTime, style: GoogleFonts.poppins(color: Colors.white70, fontSize: 12)),
          Text(job.salary, style: GoogleFonts.poppins(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
        ])
      ]),
    );
  }

  Widget _buildTag(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(color: Colors.white.withOpacity(0.2), borderRadius: BorderRadius.circular(12)),
      child: Text(text, style: GoogleFonts.poppins(color: Colors.white, fontSize: 12)),
    );
  }
}