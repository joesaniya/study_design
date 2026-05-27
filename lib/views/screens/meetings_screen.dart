import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../controllers/meeting_controller.dart';
import '../widgets/meeting_card.dart';

class MeetingsScreen extends StatelessWidget {
  const MeetingsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext buildContext) {
    return Scaffold(
      backgroundColor: const Color(
        0xFF000408,
      ), // deep void black from your screenshot
      body: SafeArea(
        bottom: true,
        child: Consumer<MeetingController>(
          builder: (context, controller, child) {
            final activeMeetings = controller.meetings;

            return CustomScrollView(
              physics: const BouncingScrollPhysics(),
              slivers: [
                // 1. Mock Top Status Bar (Matches exact clock / Cellular icons)

                // 2. Custom centered Meetings Screen Title bar (back/action overlays)
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24.0,
                      vertical: 8.0,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        // Left-aligned custom button back wrapper
                        Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(
                              0.04,
                            ), // exact custom-alpha input decoration
                            shape: BoxShape.circle,
                          ),
                          child: IconButton(
                            icon: const Icon(
                              Icons.arrow_back_ios_new_rounded,
                              size: 16,
                              color: Color(0xFFFAFAFA),
                            ),
                            onPressed: () {},
                          ),
                        ),
                        // Centered Title Text
                        const Text(
                          'Meetings',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Color(0xFFFAFAFA),
                            fontSize: 18,
                            fontFamily: 'Urbanist',
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        // Right-aligned custom option button wrapper
                        Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(
                              0.04,
                            ), // exact custom-alpha input decoration
                            shape: BoxShape.circle,
                          ),
                          child: IconButton(
                            icon: const Icon(
                              Icons.more_horiz_rounded,
                              size: 20,
                              color: Color(0xFFFAFAFA),
                            ),
                            onPressed: () {},
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SliverToBoxAdapter(child: SizedBox(height: 10)),

                // 3. Segmented control sliding tabs: Pending vs Past (matches mockup perfectly)
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24.0),
                    child: Container(
                      padding: const EdgeInsets.all(4.0),
                      decoration: BoxDecoration(
                        color: const Color(
                          0x19A1AD98,
                        ), // exact mockup border background
                        borderRadius: BorderRadius.circular(9999),
                      ),
                      child: Row(
                        children: [
                          // Pending Tab
                          Expanded(
                            child: _buildSegmentTab(
                              context: context,
                              isActive: controller.showPending,
                              label: 'Pending',
                              count: controller.pendingCount,
                              onTap: () => controller.setTab(true),
                            ),
                          ),
                          // Past Tab (Active by default in mockup)
                          Expanded(
                            child: _buildSegmentTab(
                              context: context,
                              isActive: !controller.showPending,
                              label: 'Past',
                              count: controller.pastCount,
                              onTap: () => controller.setTab(false),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SliverToBoxAdapter(child: SizedBox(height: 16)),

                // 4. Scrollable List of Glass Cards
                if (activeMeetings.isEmpty)
                  SliverFillRemaining(
                    hasScrollBody: false,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 40.0,
                        vertical: 80.0,
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.calendar_today_outlined,
                            size: 56,
                            color: Colors.white.withOpacity(0.08),
                          ),
                          const SizedBox(height: 16),
                          Text(
                            'No sessions found',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.white.withOpacity(0.4),
                            ),
                          ),
                        ],
                      ),
                    ),
                  )
                else
                  SliverPadding(
                    padding: const EdgeInsets.only(
                      left: 24.0,
                      right: 24.0,
                      bottom: 120.0,
                    ),
                    sliver: SliverList(
                      delegate: SliverChildBuilderDelegate((ctx, index) {
                        final meeting = activeMeetings[index];
                        return MeetingCard(
                          key: ValueKey(meeting.id),
                          meeting: meeting,
                          onRate: () => controller.rateTutor(meeting.id),
                        );
                      }, childCount: activeMeetings.length),
                    ),
                  ),
              ],
            );
          },
        ),
      ),
    );
  }

  // Segment Tab Builder (Draws active sliding capsules with count badges!)
  Widget _buildSegmentTab({
    required BuildContext context,
    required bool isActive,
    required String label,
    required int count,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        height: 36,
        decoration: BoxDecoration(
          color: isActive
              ? const Color(
                  0x7FA1AD98,
                ) // exact 50% opacity green highlight active tab backing
              : Colors.transparent,
          borderRadius: BorderRadius.circular(9999),
        ),
        alignment: Alignment.center,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              label,
              style: const TextStyle(
                color: Color(0xFFFAFAFA),
                fontSize: 14,
                fontFamily: 'Urbanist',
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(width: 6),
            // Count badge overlay
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: ShapeDecoration(
                gradient: isActive
                    ? const LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [Color(0xFFA1AD98), Color(0x7FA1AD98)],
                      )
                    : null,
                color: isActive
                    ? null
                    : Colors.white.withOpacity(
                        0.04,
                      ), // exact custom-alpha input decoration
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(6),
                ),
              ),
              child: Text(
                '$count',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 11,
                  fontFamily: 'Urbanist',
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
