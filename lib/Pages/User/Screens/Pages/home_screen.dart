import 'package:cineaudio/Pages/User/Views/Tabs/user_podcast.dart';
import 'package:cineaudio/Pages/User/Views/Tabs/user_series.dart';
import 'package:cineaudio/Helpers/Widgets/text_field_widget.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({
    super.key,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0; // Tracks the active tab

  final List<String> _tabNames = ["Series", "Podcasts", "Films", "Sports"];
  
  final List<Widget> _screens = [
    const SeriesScreen(),
    const PodcastScreen(),
    const Center(child: Text("Films", style: TextStyle(color: Colors.white))),
    const Center(child: Text("Sports", style: TextStyle(color: Colors.white))),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF181818),
      body: Padding(
        padding: const EdgeInsets.only(top: 7, left: 18, right: 18, bottom: 7),
        child: Column(
          children: [
            const SizedBox(height: 10),
            // Search Bar
            SizedBox(
              height: 38,
              child: TextFieldWidget(
                keyboardType: TextInputType.text,
                textColor: Colors.white,
                cursorColor: const Color(0xFFED2C67),
                focusBorderColor: const Color(0xFFED2C67),
                borderColor: Colors.transparent,
                fillColor: const Color(0xFF272727),
                prefixIcon: Image.asset("assets/icons/Search_alt.png"),
                hintText: "Search Here!",
                hintColor: const Color(0xFFBFBFBF),
                curve: 10,
              ),
            ),
            const SizedBox(height: 20),

            // Custom Tab Buttons with 4 Buttons Visible
            SizedBox(
              height: 40,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: _tabNames.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 5),
                    child: ElevatedButton(
                      onPressed: () {
                        setState(() {
                          _selectedIndex = index;
                        });
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: _selectedIndex == index
                            ? const Color.fromARGB(101, 237, 44, 102)
                            : const Color(0xFF272727),
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        padding: const EdgeInsets.symmetric(horizontal: 18),
                      ),
                      child: Text(
                        _tabNames[index],
                        style: GoogleFonts.poppins(
                          fontWeight: FontWeight.w400,
                          fontSize: 14,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 20),

            // Page View: Changes Based on Selected Tab
            Expanded(
              child: IndexedStack(
                index: _selectedIndex,
                children: _screens,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
