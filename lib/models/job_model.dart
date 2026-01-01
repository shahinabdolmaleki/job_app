import 'package:flutter/material.dart';

class Job {
  final String id;
  final String title;
  final String company;
  final String location;
  final String experience;
  final String type;
  final String description;
  final String salary;
  final String postedTime;
  final Color cardColor; // رنگ کارت در لیست
  final Color logoBgColor; // رنگ پس‌زمینه لوگو
  final IconData icon;

  const Job({
    required this.id,
    required this.title,
    required this.company,
    required this.location,
    required this.experience,
    required this.type,
    required this.description,
    required this.salary,
    required this.postedTime,
    required this.cardColor,
    required this.logoBgColor,
    required this.icon,
  });

  // داده‌های تستی
  static List<Job> get dummyJobs => [
        const Job(
          id: '1',
          title: 'Sr. UX Designer',
          company: 'Google',
          location: 'New York',
          experience: '3 years exp.',
          type: 'Fulltime',
          description: "UX Designers are the synthesis of design and development. They take Google's most innovative product concepts...",
          salary: '\$50K/mo',
          postedTime: 'Posted 2 days ago',
          cardColor: Color(0xFF554AFF), // بنفش
          logoBgColor: Colors.white,
          icon: Icons.g_mobiledata,
        ),
        const Job(
          id: '2',
          title: 'Project Manager',
          company: 'Airbnb',
          location: 'Sydney',
          experience: '1-5 years exp.',
          type: 'Part-time',
          description: "Airbnb was born in 2007 when two Hosts welcomed three guests to their San Francisco home...",
          salary: '\$25K/mo',
          postedTime: 'Posted 5 days ago',
          cardColor: Color(0xFFFF3B30), // قرمز
          logoBgColor: Colors.white,
          icon: Icons.house,
        ),
        const Job(
          id: '3',
          title: 'Graphic Designer',
          company: 'Spotify',
          location: 'Remote',
          experience: 'Freshers',
          type: 'Fulltime',
          description: "We are looking for a creative Graphic Designer with up-to-date knowledge to interpret our clients needs...",
          salary: '\$50K/mo',
          postedTime: 'Posted 2 days ago',
          cardColor: Color(0xFFFFCC00), // زرد
          logoBgColor: Colors.black,
          icon: Icons.music_note,
        ),
      ];
}