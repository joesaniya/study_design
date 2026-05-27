import 'package:flutter/material.dart';
import '../../models/meeting.dart';
import 'avatar_stack.dart';

class MeetingCard extends StatelessWidget {
  final Meeting meeting;
  final VoidCallback onRate;

  const MeetingCard({
    Key? key,
    required this.meeting,
    required this.onRate,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Aggregate tutor description text
    String tutorLabel = '';
    if (meeting.tutorNames.isEmpty) {
      tutorLabel = 'No tutors assigned';
    } else if (meeting.tutorNames.length == 1) {
      tutorLabel = meeting.tutorNames[0];
    } else {
      tutorLabel = '${meeting.tutorNames[0]} · ${meeting.tutorNames.length - 1} others';
    }

    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(vertical: 8.0),
      padding: const EdgeInsets.all(16.0),
      decoration: ShapeDecoration(
        color: const Color(0x19A1AD98), // exact 10% translucent Sage card color
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(
            color: Color(0x19A1AD98),
            width: 1.0,
          ),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 1. Language Flag + Date and Time slots row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  // Beautiful circular language avatar/flag representation
                  Container(
                    width: 16,
                    height: 16,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: Color(0xFFA1AD98),
                    ),
                    child: const Icon(
                      Icons.translate_rounded,
                      size: 10,
                      color: Color(0xFF000408),
                    ),
                  ),
                  const SizedBox(width: 6),
                  Text(
                    meeting.language,
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.7),
                      fontSize: 14,
                      fontFamily: 'Urbanist',
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  Icon(
                    Icons.calendar_today_rounded,
                    size: 11,
                    color: Colors.white.withOpacity(0.7),
                  ),
                  const SizedBox(width: 4),
                  Text(
                    meeting.date,
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.7),
                      fontSize: 12,
                      fontFamily: 'Urbanist',
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(width: 6),
                  Text(
                    '•',
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.7),
                    ),
                  ),
                  const SizedBox(width: 6),
                  Text(
                    meeting.timeSlot,
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.7),
                      fontSize: 12,
                      fontFamily: 'Urbanist',
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 12),

          // 2. Muted Sage Divider line
          Container(
            width: double.infinity,
            height: 1.0,
            color: const Color(0x19A1AD98),
          ),
          const SizedBox(height: 12),

          // 3. Topic Header and Tutors row
          Text(
            meeting.topic,
            style: const TextStyle(
              color: Color(0xFFFAFAFA),
              fontSize: 16,
              fontFamily: 'Urbanist',
              fontWeight: FontWeight.bold,
              letterSpacing: -0.2,
            ),
          ),
          const SizedBox(height: 10),

          // 4. Overlapping Avatar list row next to tutor label text
          Row(
            children: [
              AvatarStack(avatars: meeting.tutorAvatars),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  tutorLabel,
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.7),
                    fontSize: 14,
                    fontFamily: 'Urbanist',
                    fontWeight: FontWeight.w500,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // 5. Rate tutor button
          GestureDetector(
            onTap: meeting.isRated ? null : onRate,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: double.infinity,
              height: 36,
              decoration: ShapeDecoration(
                color: meeting.isRated
                    ? const Color(0x0FA1AD98) // muted card
                    : const Color(0x33A1AD98), // exact 20% card-foreground color
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(9999),
                  side: BorderSide(
                    color: meeting.isRated ? Colors.transparent : const Color(0x19A1AD98),
                    width: 1.0,
                  ),
                ),
              ),
              alignment: Alignment.center,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    meeting.isRated
                        ? Icons.check_circle_rounded
                        : Icons.star_border_rounded,
                    size: 16,
                    color: meeting.isRated ? const Color(0xFFA1AD98) : const Color(0xFFFAFAFA),
                  ),
                  const SizedBox(width: 6),
                  Text(
                    meeting.isRated ? 'Tutor Rated' : 'Rate tutor',
                    style: TextStyle(
                      color: meeting.isRated ? const Color(0xFFA1AD98) : const Color(0xFFFAFAFA),
                      fontSize: 14,
                      fontFamily: 'Urbanist',
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
