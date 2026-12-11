import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

// MAIN APPLICATION
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}

// HOME PAGE
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F3FF),

      body: SafeArea(
        child: Container(
          margin: const EdgeInsets.all(16),

          // MAIN CONTAINER
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(25),
            boxShadow: [
              BoxShadow(
                color: Colors.deepPurple.withOpacity(0.12),
                blurRadius: 15,
                offset: const Offset(0, 5),
              ),
            ],
          ),

          child: Padding(
            padding: const EdgeInsets.all(15),

            child: Column(
              children: [
                // TOP SECTION
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,

                  children: [
                    // BURGER MENU BUTTON
                    gradientButton(icon: Icons.menu, width: 65, height: 55),

                    // USER PROFILE BUTTON
                    gradientButton(
                      icon: Icons.person_outline,
                      width: 65,
                      height: 65,
                    ),
                  ],
                ),

                // CENTER CONTENT BOX
                Expanded(
                  child: Center(
                    child: FractionallySizedBox(
                      widthFactor: 0.75,
                      heightFactor: 0.60,

                      child: Container(
                        padding: const EdgeInsets.all(20),

                        decoration: BoxDecoration(
                          color: const Color(0xFFF9F7FF),
                          borderRadius: BorderRadius.circular(20),

                          border: Border.all(
                            color: const Color(0xFFB9A0F5),
                            width: 2,
                          ),
                        ),

                        // TEXT INSIDE THE BOX
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,

                          children: [
                            const Icon(
                              Icons.waving_hand,
                              color: Color(0xFF7B2FF7),
                              size: 50,
                            ),

                            const SizedBox(height: 15),

                            const Text(
                              'WELCOME!',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 25,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF7B2FF7),
                              ),
                            ),

                            const SizedBox(height: 10),

                            const Text(
                              'Your Digital Space',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 17,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFF2196F3),
                              ),
                            ),

                            const SizedBox(height: 12),

                            const Text(
                              'Explore and enjoy your experience.',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 13,
                                color: Colors.black54,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),

                // CHAT BUTTON
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,

                  children: [
                    gradientButton(
                      icon: Icons.chat_bubble_outline,
                      width: 85,
                      height: 60,
                      isOblong: true,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // GRADIENT BUTTON DESIGN
  static Widget gradientButton({
    required IconData icon,
    required double width,
    required double height,
    bool isOblong = false,
  }) {
    return Container(
      width: width,
      height: height,

      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF7B2FF7), Color(0xFF2196F3)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),

        borderRadius: BorderRadius.circular(isOblong ? 30 : 18),

        boxShadow: [
          BoxShadow(
            color: const Color(0xFF7B2FF7).withOpacity(0.3),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),

      // ICON BUTTON - NO FUNCTION YET
      child: IconButton(
        onPressed: () {
          // No action yet
        },

        icon: Icon(icon, color: Colors.white, size: 32),
      ),
    );
  }
}
