import 'package:cineaudio/Pages/User/Views/series_card.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SeriesScreen extends StatelessWidget {
  const SeriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "For You",
                  style: GoogleFonts.poppins(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                      fontSize: 16),
                ),
                TextButton(
                  onPressed: () {},
                  child: Text(
                    "View All",
                    style: GoogleFonts.poppins(
                        color: const Color(0xFFED2C67),
                        fontWeight: FontWeight.w600,
                        fontSize: 12),
                  ),
                )
              ],
            ),
          ),
          const SizedBox(height: 5), // Reduced space
          SizedBox(
            height: 190, // Set height for horizontal scrolling
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: 10, // Display 10 items
              itemBuilder: (context, index) {
                return const SeriesCard(); // Reusable card widget
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Top Searches",
                  style: GoogleFonts.poppins(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                      fontSize: 16),
                ),
                TextButton(
                  onPressed: () {},
                  child: Text(
                    "View All",
                    style: GoogleFonts.poppins(
                        color: const Color(0xFFED2C67),
                        fontWeight: FontWeight.w600,
                        fontSize: 12),
                  ),
                )
              ],
            ),
          ),
          const SizedBox(height: 5), // Reduced space
          SizedBox(
            height: 190, // Set height for horizontal scrolling
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: 10, // Display 10 items
              itemBuilder: (context, index) {
                return const SeriesCard(); // Reusable card widget
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Recommended",
                  style: GoogleFonts.poppins(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                      fontSize: 16),
                ),
                TextButton(
                  onPressed: () {},
                  child: Text(
                    "View All",
                    style: GoogleFonts.poppins(
                        color: const Color(0xFFED2C67),
                        fontWeight: FontWeight.w600,
                        fontSize: 12),
                  ),
                )
              ],
            ),
          ),
          const SizedBox(height: 5), // Reduced space
          SizedBox(
            height: 190, // Set height for horizontal scrolling
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: 10, // Display 10 items
              itemBuilder: (context, index) {
                return const SeriesCard(); // Reusable card widget
              },
            ),
          ),
        ],
      ),
    );
  }
}

