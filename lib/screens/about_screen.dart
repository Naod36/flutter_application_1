import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart'; // Add this to pubspec.yaml if you want clickable links
import 'package:font_awesome_flutter/font_awesome_flutter.dart'; // Add this import

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text("About", style: TextStyle(color: Colors.white)),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Stack(
        children: [
          // Same background Orbs for consistency
          Align(
            alignment: const AlignmentDirectional(3, -0.3),
            child: Container(
              height: 300,
              width: 300,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.deepPurple,
              ),
            ),
          ),
          Align(
            alignment: const AlignmentDirectional(-3, -0.3),
            child: Container(
              height: 300,
              width: 300,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.deepPurple,
              ),
            ),
          ),
          Align(
            alignment: const AlignmentDirectional(0, -1.2),
            child: Container(
              height: 300,
              width: 600,
              decoration: const BoxDecoration(color: Colors.indigo),
            ),
          ),
          BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 100.0, sigmaY: 100.0),
            child: Container(
              decoration: const BoxDecoration(color: Colors.transparent),
            ),
          ),

          // About Content
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(30.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const SizedBox(height: 20),

                  // --- GLASSMORPHIC CARD START ---
                  ClipRRect(
                    borderRadius: BorderRadius.circular(25),
                    child: BackdropFilter(
                      filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(
                          vertical: 30,
                          horizontal: 20,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(
                            0.10,
                          ), // Very subtle white tint
                          borderRadius: BorderRadius.circular(25),
                          border: Border.all(
                            color: Colors.white.withOpacity(
                              0.1,
                            ), // The "shine" on the edge
                            width: 1,
                          ),
                        ),
                        child: Column(
                          children: [
                            // --- YOUR APP LOGO START ---
                            Container(
                              height: 100,
                              width: 100,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(
                                      0.2,
                                    ), // Deep shadow
                                    blurRadius: 10, // Softness
                                    spreadRadius: 1, // How far it reaches
                                    offset: const Offset(
                                      0,
                                      10,
                                    ), // Moves shadow down for "lift"
                                  ),
                                  BoxShadow(
                                    color: Colors.deepPurple.withOpacity(
                                      0.3,
                                    ), // Secondary glow shadow
                                    blurRadius: 30,
                                    spreadRadius: -5,
                                  ),
                                ],
                              ),
                              child: ClipOval(
                                child: Image.asset(
                                  'assets/icon.png',
                                  fit: BoxFit.cover,
                                  errorBuilder: (context, error, stackTrace) {
                                    // Fallback if the image path is wrong or file is missing
                                    return const Icon(
                                      Icons.error,
                                      color: Colors.white,
                                    );
                                  },
                                ),
                              ),
                            ),
                            // --- YOUR APP LOGO END ---
                            const SizedBox(height: 20),
                            const Text(
                              "Weather",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 28,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const Text(
                              "Version 1.0.0",
                              style: TextStyle(
                                color: Colors.white70,
                                fontSize: 14,
                              ),
                            ),
                            const SizedBox(height: 25),
                            const Text(
                              "A minimalist weather app built with Flutter and BLoC. Real-time data provided by OpenWeather API.",
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 15,
                                height: 1.5,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  // --- GLASSMORPHIC CARD END ---
                  const Spacer(),
                  const Divider(color: Colors.white24),
                  const Text(
                    "DEVELOPER",
                    style: TextStyle(
                      color: Colors.deepPurpleAccent,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 2,
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    "NasDev",
                    style: TextStyle(color: Colors.white, fontSize: 18),
                  ),
                  const SizedBox(height: 5),
                  const Text(
                    "Addis Ababa, Ethiopia",
                    style: TextStyle(color: Colors.white60),
                  ),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.email, color: Colors.white),
                        onPressed: () async {
                          final Uri emailLaunchUri = Uri(
                            scheme: 'mailto',
                            path: 'naodk36@gmail.com',
                            queryParameters: {
                              'subject': 'Feedback for NasDev Weather App',
                            },
                          );
                          if (await canLaunchUrl(emailLaunchUri)) {
                            await launchUrl(emailLaunchUri);
                          }
                        }, // Add your email logic
                      ),
                      IconButton(
                        icon: const FaIcon(
                          // Use FaIcon for FontAwesome icons
                          FontAwesomeIcons.github,
                          color: Colors.white,
                          size:
                              24, // Matches the visual weight of your other icons
                        ),
                        onPressed: () async {
                          final Uri githubUri = Uri.parse(
                            'https://github.com/naod36',
                          );
                          if (await canLaunchUrl(githubUri)) {
                            await launchUrl(
                              githubUri,
                              mode: LaunchMode.externalApplication,
                            );
                          }
                        }, // Add your GitLab/GitHub link
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
