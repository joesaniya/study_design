import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:task_study_app/views/screens/photo_view_screen.dart';
import '../../controllers/task_controller.dart';
import '../widgets/progress_ticks.dart';
import 'flashcard_screen.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext buildContext) {
    return Scaffold(
      backgroundColor: const Color(0xFF000408),
      body: SafeArea(
        bottom: true,
        child: Consumer<TaskController>(
          builder: (context, controller, child) {
            final pct = controller.progressPercentage;

            return CustomScrollView(
              physics: const BouncingScrollPhysics(),
              slivers: [
                /*  SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 12.0),
                    child: Center(
                      child: SizedBox(
                        width: 220,
                        height: 240,
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            Positioned(
                              top: 30,
                              child: Container(
                                width: 140,
                                height: 140,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  boxShadow: [
                                    BoxShadow(
                                      color: const Color(
                                        0xFFA1AD98,
                                      ).withOpacity(0.25),
                                      blurRadius: 50,
                                      spreadRadius: 15,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            Positioned(
                              top: 0,
                              child: Image.asset(
                                'assets/images/lumio_character.png',
                                width: 185,
                                height: 185,
                                fit: BoxFit.contain,
                              ),
                            ),
                            Positioned(
                              bottom: 12,
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 22,
                                  vertical: 8,
                                ),
                                decoration: BoxDecoration(
                                  color: const Color(
                                    0xFF10141A,
                                  ).withOpacity(0.85),
                                  borderRadius: BorderRadius.circular(100),
                                  border: Border.all(
                                    color: const Color(
                                      0xFFFAFAFA,
                                    ).withOpacity(0.08),
                                    width: 1.0,
                                  ),
                                ),
                                child: Text(
                                  'Lumio',
                                  style: GoogleFonts.geist(
                                    fontSize: 13,
                                    fontWeight: FontWeight.bold,
                                    color: const Color(0xFFFAFAFA),
                                    letterSpacing: 0.5,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),*/
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 12.0),
                    child: Center(
                      child: SizedBox(
                        width: 220,
                        height: 240,
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            // ── Teal radial glow behind character ──────────────
                            Positioned(
                              top: 20,
                              child: Container(
                                width: 160,
                                height: 160,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  boxShadow: [
                                    BoxShadow(
                                      color: const Color(
                                        0xFF00C9A7,
                                      ).withOpacity(0.28),
                                      blurRadius: 70,
                                      spreadRadius: 20,
                                    ),
                                    BoxShadow(
                                      color: const Color(
                                        0xFF00C9A7,
                                      ).withOpacity(0.12),
                                      blurRadius: 120,
                                      spreadRadius: 40,
                                    ),
                                  ],
                                ),
                              ),
                            ),

                            // ── Character image ────────────────────────────────
                            Positioned(
                              top: 0,
                              child: Image.asset(
                                'assets/images/lumio_character.png',
                                width: 185,
                                height: 185,
                                fit: BoxFit.contain,
                              ),
                            ),

                            // ── Glassmorphism "Lumio" pill ─────────────────────
                            Positioned(
                              bottom: 12,
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(100),
                                child: BackdropFilter(
                                  filter: ImageFilter.blur(
                                    sigmaX: 12,
                                    sigmaY: 12,
                                  ),
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 28,
                                      vertical: 9,
                                    ),
                                    decoration: BoxDecoration(
                                      color: const Color(
                                        0xFF1A2030,
                                      ).withOpacity(0.72),
                                      borderRadius: BorderRadius.circular(100),
                                      border: Border.all(
                                        color: Colors.white.withOpacity(0.10),
                                        width: 1.0,
                                      ),
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.black.withOpacity(0.30),
                                          blurRadius: 16,
                                          offset: const Offset(0, 4),
                                        ),
                                      ],
                                    ),
                                    child: Text(
                                      'Lumio',
                                      style: GoogleFonts.geist(
                                        fontSize: 13,
                                        fontWeight: FontWeight.w700,
                                        color: const Color(0xFFFAFAFA),
                                        letterSpacing: 0.6,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),

                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24.0,
                      vertical: 8.0,
                    ),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Overall Progress',
                              style: GoogleFonts.geist(
                                color: const Color(0xFFFAFAFA),
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              '${(pct * 100).toStringAsFixed(0)}%',
                              style: GoogleFonts.geist(
                                color: const Color(0xFFFAFAFA),
                                fontSize: 14,
                                fontWeight: FontWeight.w900,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        ProgressTicks(progress: pct),
                      ],
                    ),
                  ),
                ),

                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24.0,
                      vertical: 24.0,
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: _buildActionCard(
                            context: buildContext,
                            icon: Icons.auto_stories_outlined,
                            title: 'Create flashcards',
                            onTap: () {
                              Navigator.push(
                                buildContext,
                                MaterialPageRoute(
                                  builder: (_) => const FlashcardScreen(),
                                ),
                              );
                            },
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: _buildActionCard(
                            context: buildContext,
                            icon: Icons.edit_note_rounded,
                            title: 'Exam simulation',
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.only(left: 24.0, bottom: 12.0),
                    child: Text(
                      'Learning Resources',
                      style: GoogleFonts.geist(
                        color: const Color(0xFFFAFAFA).withOpacity(0.4),
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),

                SliverPadding(
                  padding: const EdgeInsets.only(
                    left: 24.0,
                    right: 24.0,
                    bottom: 120.0,
                  ),
                  sliver: SliverList(
                    delegate: SliverChildListDelegate([
                      _buildResourceRow(
                        // icon: Icons.layers_outlined,
                        imagePath: 'assets/images/my_index_card.png',
                        title: 'My index cards',
                        onTap: () {
                          Navigator.push(
                            buildContext,
                            MaterialPageRoute(
                              builder: (_) => const FlashcardScreen(),
                            ),
                          );
                        },
                      ),
                      _buildResourceRow(
                        imagePath: 'assets/images/completed_exams.png',
                        title: 'Completed exams',
                        onTap: () {
                          Navigator.push(
                            buildContext,
                            MaterialPageRoute(
                              builder: (_) => const PhotoViewerPage(),
                            ),
                          );
                        },
                      ),
                      _buildResourceRow(
                        imagePath: 'assets/images/class-test.png',
                        title: 'Class tests',
                      ),
                      _buildResourceRow(
                        imagePath: 'assets/images/schoolwork.png',
                        title: 'SchoolWork',
                      ),
                      _buildResourceRow(
                        imagePath: 'assets/images/school-profile.png',
                        title: 'School Profile',
                      ),
                    ]),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildActionCard({
    required BuildContext context,
    required IconData icon,
    required String title,
    VoidCallback? onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 120,
        decoration: ShapeDecoration(
          gradient: const LinearGradient(
            begin: Alignment(0.00, 0.00),
            end: Alignment(1.00, 1.00),
            colors: [Color(0x19A1AD98), Color(0x42A1AD98)],
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        padding: const EdgeInsets.all(18.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFAFAFA).withOpacity(0.04),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(icon, color: const Color(0xFFFAFAFA), size: 20),
                ),
                Icon(
                  Icons.north_east_rounded,
                  color: const Color(0xFFFAFAFA).withOpacity(0.4),
                  size: 16,
                ),
              ],
            ),
            Text(
              title,
              style: GoogleFonts.geist(
                color: const Color(0xFFFAFAFA),
                fontSize: 14,
                fontWeight: FontWeight.bold,
                letterSpacing: -0.2,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildResourceRow({
    required String imagePath,
    required String title,
    VoidCallback? onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 6.0),
        padding: const EdgeInsets.all(16.0),
        decoration: BoxDecoration(
          color: const Color(0xFF10141A),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: const Color(0xFFFAFAFA).withOpacity(0.03),
            width: 1.0,
          ),
        ),
        child: Row(
          children: [
            Image.asset(
              imagePath,
              width: 20,
              height: 20,
              color: const Color(
                0xFFFAFAFA,
              ), // tint if PNG is a silhouette/icon
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                title,
                style: GoogleFonts.geist(
                  color: const Color(0xFFFAFAFA),
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            Icon(
              Icons.chevron_right_rounded,
              color: const Color(0xFFFAFAFA).withOpacity(0.3),
              size: 20,
            ),
          ],
        ),
      ),
    );
  }
}
