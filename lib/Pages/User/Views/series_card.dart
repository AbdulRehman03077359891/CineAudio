
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SeriesCard extends StatelessWidget {
  const SeriesCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 10),
      child: SizedBox(
        width: 152,
        height: 190,
        child: Card(
          color: const Color(0xFF272727),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          child: Wrap(
            // crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius:
                    const BorderRadius.vertical(top: Radius.circular(20)),
                child: Image.asset(
                  "assets/images/Rectangle 4277.png",
                  fit: BoxFit.cover,
                  width: double.infinity,
                  height: 114,
                ),
              ),
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 8.0, vertical: 5),
                child: SizedBox(
                  height: 76,
                  width: 142,
                  child: Stack(
                    // crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Disney Princess",
                        style: GoogleFonts.poppins(
                            color: Colors.white,
                            fontWeight: FontWeight.w500,
                            fontSize: 15),
                      ),
                      Positioned(
                        top: 3,
                        child: Row(
                          children: [
                            Text(
                              "10 Episodes",
                              style: GoogleFonts.poppins(
                                  color: const Color(0xFFED2C67),
                                  fontWeight: FontWeight.w400,
                                  fontSize: 12),
                            ),
                            const SizedBox(
                              width: 25,
                            ),
                            IconButton(
                              onPressed: () {},
                              icon: const Icon(
                                Icons.keyboard_arrow_down_rounded,
                                size: 18, // Slightly larger for better tap
                                color: Color(0xFFED2C67),
                              ),
                            )
                          ],
                        ),
                      ),
                      Positioned(
                        top: 20,
                        child: Row(
                          children: [
                            Row(
                              children: List.generate(5, (index) {
                                return Icon(
                                  index < 3 ? Icons.star : Icons.star_border,
                                  size: 10,
                                  color:
                                      index < 3 ? Colors.yellow : Colors.white,
                                );
                              }),
                            ),
                            const SizedBox(
                              width: 45,
                            ),
                            IconButton(
                              onPressed: () {},
                              icon: const Icon(
                                Icons.favorite_border,
                                size: 18, // Slightly larger for better tap
                                color: Color(0xFFED2C67),
                              ),
                              padding: EdgeInsets.zero,
                              constraints: const BoxConstraints(),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}