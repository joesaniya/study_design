import 'package:flutter/material.dart';

class ProgressTicks extends StatelessWidget {
  final double progress; // between 0.0 and 1.0
  final int totalTicks;  // default 44 to match mockup

  const ProgressTicks({
    Key? key,
    required this.progress,
    this.totalTicks = 44,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final activeTicksCount = (progress * totalTicks).round();

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: List.generate(totalTicks, (index) {
        final isActive = index < activeTicksCount;
        
        return Expanded(
          child: Container(
            height: 16,
            margin: const EdgeInsets.symmetric(horizontal: 1.5),
            decoration: ShapeDecoration(
              gradient: isActive
                ? const LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Color(0xFFA1AD98),
                      Color(0x7FA1AD98),
                    ],
                  )
                : null,
              color: isActive ? null : const Color(0x19A1AD98),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(100),
              ),
            ),
          ),
        );
      }),
    );
  }
}
