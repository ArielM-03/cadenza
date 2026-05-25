import 'package:flutter/material.dart';
import '../models/sound_profile.dart';
import 'home_screen.dart';

class ResultsScreen extends StatelessWidget {
  final SoundProfile profile;
  const ResultsScreen({super.key, required this.profile});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              // Header
              Center(
                child: Text(
                  'Your Sound Profile',
                  style: TextStyle(
                    fontFamily: 'Inter',
                    color: const Color(0xFF9E8E8A),
                    fontSize: 14,
                    letterSpacing: 2.0,
                  ),
                ),
              ),

              const SizedBox(height: 24),

              // Profile Identity Card
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(28),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFFC4737A), Color(0xFF8B3A42)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      profile.name,
                      style: const TextStyle(
                        fontFamily: 'PlayfairDisplay',
                        color: Color(0xFFF0EAE4),
                        fontSize: 36,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      profile.description,
                      style: const TextStyle(
                        fontFamily: 'Inter',
                        color: Color(0xFFF0EAE4),
                        fontSize: 15,
                        height: 1.5,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              // Genres Section
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: const Color(0xFF242020),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: const Color(0xFFC4737A).withOpacity(0.2),
                    width: 1.5,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Your Top Genres',
                      style: TextStyle(
                        fontFamily: 'PlayfairDisplay',
                        color: Color(0xFFF0EAE4),
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: profile.genres.map((genre) {
                        return Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFFC4737A).withOpacity(0.15),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                              color: const Color(0xFFC4737A).withOpacity(0.4),
                            ),
                          ),
                          child: Text(
                            genre,
                            style: const TextStyle(
                              fontFamily: 'Inter',
                              color: Color(0xFFF0EAE4),
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              // Artists Section
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: const Color(0xFF242020),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: const Color(0xFF8B3A42).withOpacity(0.2),
                    width: 1.5,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Artists You May Enjoy',
                      style: TextStyle(
                        fontFamily: 'PlayfairDisplay',
                        color: Color(0xFFF0EAE4),
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Column(
                      children: profile.artists.asMap().entries.map((entry) {
                        final artist = entry.value;
                        final songs = artist['songs'] as List<String>;
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 20),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Artist Name Row
                              Row(
                                children: [
                                  Container(
                                    width: 32,
                                    height: 32,
                                    decoration: BoxDecoration(
                                      gradient: const LinearGradient(
                                        colors: [
                                          Color(0xFFC4737A),
                                          Color(0xFF8B3A42),
                                        ],
                                      ),
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: Center(
                                      child: Text(
                                        '${entry.key + 1}',
                                        style: const TextStyle(
                                          fontFamily: 'Inter',
                                          color: Color(0xFFF0EAE4),
                                          fontWeight: FontWeight.bold,
                                          fontSize: 14,
                                        ),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Text(
                                    artist['name'] as String,
                                    style: const TextStyle(
                                      fontFamily: 'Inter',
                                      color: Color(0xFFF0EAE4),
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 10),
                              // Songs List
                              ...songs.map((song) => Padding(
                                padding: const EdgeInsets.only(
                                  left: 44,
                                  bottom: 6,
                                ),
                                child: Row(
                                  children: [
                                    const Icon(
                                      Icons.music_note,
                                      color: Color(0xFF8B3A42),
                                      size: 14,
                                    ),
                                    const SizedBox(width: 8),
                                    Text(
                                      song,
                                      style: const TextStyle(
                                        fontFamily: 'Inter',
                                        color: Color(0xFF9E8E8A),
                                        fontSize: 14,
                                      ),
                                    ),
                                  ],
                                ),
                              )),
                            ],
                          ),
                        );
                      }).toList(),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              // Retake Button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const HomeScreen(),
                      ),
                      (route) => false,
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFC4737A),
                    foregroundColor: const Color(0xFFF0EAE4),
                    padding: const EdgeInsets.symmetric(vertical: 18),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  child: const Text(
                    'Retake Quiz',
                    style: TextStyle(
                      fontFamily: 'Inter',
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}