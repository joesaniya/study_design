import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../controllers/task_controller.dart';
import '../widgets/progress_ticks.dart';
import 'flashcard_screen.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext buildContext) {
    return Scaffold(
      backgroundColor: const Color(
        0xFF000408,
      ), // exact pitch black void background from screenshot
      body: SafeArea(
        bottom: true,
        child: Consumer<TaskController>(
          builder: (context, controller, child) {
            final pct = controller.progressPercentage;

            return CustomScrollView(
              physics: const BouncingScrollPhysics(),
              slivers: [
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 12.0),
                    child: Center(
                      child: Container(
                        width: 220,
                        height: 240,
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            // Glowing background halo behind character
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
                            // Custom generated high-fidelity 3D character asset!
                            Positioned(
                              top: 0,
                              child: Image.asset(
                                'assets/images/lumio_character.png',
                                width: 185,
                                height: 185,
                                fit: BoxFit.contain,
                              ),
                            ),
                            // Floating Glassmorphic "Lumio" label at the bottom of the card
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
                                child: const Text(
                                  'Lumio',
                                  style: TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFFFAFAFA),
                                    fontFamily: 'Urbanist',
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
                ),

                // 3. Dynamic Progress Ticks rows (matches overall 71% progress exactly)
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
                            const Text(
                              'Overall Progress',
                              style: TextStyle(
                                color: Color(0xFFFAFAFA),
                                fontSize: 14,
                                fontFamily: 'Urbanist',
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              '${(pct * 100).toStringAsFixed(0)}%',
                              style: const TextStyle(
                                color: Color(0xFFFAFAFA),
                                fontSize: 14,
                                fontFamily: 'Urbanist',
                                fontWeight: FontWeight.w900,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        // Dynamic rows of vertical progress tick capsule lines
                        ProgressTicks(progress: pct),
                      ],
                    ),
                  ),
                ),

                // 4. Quick Action Grid Cards (Flascards & Simulation)
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24.0,
                      vertical: 24.0,
                    ),
                    child: Row(
                      children: [
                        // Left Card: Create flashcards
                        Expanded(
                          child: _buildActionCard(
                            context: context,
                            icon: Icons.auto_stories_outlined,
                            title: 'Create flashcards',
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => const FlashcardScreen(),
                                ),
                              );
                            },
                          ),
                        ),
                        const SizedBox(width: 16),
                        // Right Card: Exam simulation
                        Expanded(
                          child: _buildActionCard(
                            context: context,
                            icon: Icons.edit_note_rounded,
                            title: 'Exam simulation',
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                // 5. Learning Resources Section Header
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.only(left: 24.0, bottom: 12.0),
                    child: Text(
                      'Learning Resources',
                      style: TextStyle(
                        color: const Color(0xFFFAFAFA).withOpacity(0.4),
                        fontSize: 13,
                        fontFamily: 'Urbanist',
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),

                // 6. Learning Resources list items (dynamic checklist of custom enums / tasks)
                SliverPadding(
                  padding: const EdgeInsets.only(
                    left: 24.0,
                    right: 24.0,
                    bottom: 120.0,
                  ),
                  sliver: SliverList(
                    delegate: SliverChildListDelegate([
                      _buildResourceRow(
                        icon: Icons.layers_outlined,
                        title: 'My index cards',
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const FlashcardScreen(),
                            ),
                          );
                        },
                      ),
                      _buildResourceRow(
                        icon: Icons.assignment_turned_in_outlined,
                        title: 'Completed exams',
                      ),
                      _buildResourceRow(
                        icon: Icons.fact_check_outlined,
                        title: 'Class tests',
                      ),
                      _buildResourceRow(
                        icon: Icons.school_outlined,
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

  // Helper builder for Action Grid Cards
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
          gradient: LinearGradient(
            begin: Alignment(0.00, 0.00),
            end: Alignment(1.00, 1.00),
            colors: [const Color(0x19A1AD98), const Color(0x42A1AD98)],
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
                // Circular backing for the card icon
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFAFAFA).withOpacity(0.04),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(icon, color: const Color(0xFFFAFAFA), size: 20),
                ),
                // Top-right diagonal shortcut arrow
                Icon(
                  Icons.north_east_rounded,
                  color: const Color(0xFFFAFAFA).withOpacity(0.4),
                  size: 16,
                ),
              ],
            ),
            Text(
              title,
              style: const TextStyle(
                color: Color(0xFFFAFAFA),
                fontSize: 14,
                fontFamily: 'Urbanist',
                fontWeight: FontWeight.bold,
                letterSpacing: -0.2,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Helper builder for List Rows
  Widget _buildResourceRow({
    required IconData icon,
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
            Icon(icon, color: const Color(0xFFFAFAFA), size: 20),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                title,
                style: const TextStyle(
                  color: Color(0xFFFAFAFA),
                  fontSize: 14,
                  fontFamily: 'Urbanist',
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
