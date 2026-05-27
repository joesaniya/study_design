import 'dart:math';
import 'package:flutter/material.dart';

class FlashcardScreen extends StatefulWidget {
  const FlashcardScreen({super.key});

  @override
  State<FlashcardScreen> createState() => _FlashcardScreenState();
}

class _FlashcardScreenState extends State<FlashcardScreen> with SingleTickerProviderStateMixin {
  // Flashcard items list (12 high-fidelity productivity items)
  final List<Map<String, String>> _flashcards = [
    {
      'question': 'What is the significance of linear equations?',
      'answer': 'They represent straight lines and model constant rates of change in real-world scenarios.',
      'category': 'Ask',
    },
    {
      'question': 'What does the slope of a line represent?',
      'answer': 'The rate of change of the dependent variable with respect to the independent variable.',
      'category': 'Study',
    },
    {
      'question': 'What is the slope-intercept form?',
      'answer': 'y = mx + b, where m is the slope and b is the y-intercept.',
      'category': 'Formula',
    },
    {
      'question': 'How do you find the y-intercept?',
      'answer': 'Set x = 0 and solve the equation for y.',
      'category': 'Method',
    },
    {
      'question': 'What is a system of linear equations?',
      'answer': 'A set of two or more linear equations with the same variables.',
      'category': 'Concept',
    },
    {
      'question': 'What does a parallel system represent?',
      'answer': 'No solution, since the lines have the same slope but different intercepts.',
      'category': 'Theory',
    },
    {
      'question': 'What is the point of intersection?',
      'answer': 'The coordinate point (x, y) that satisfies all equations in the system.',
      'category': 'Ask',
    },
    {
      'question': 'What is a constant rate of change?',
      'answer': 'A ratio that compares equal changes in dependent and independent variables.',
      'category': 'Study',
    },
    {
      'question': 'How do you graph a linear equation?',
      'answer': 'Plot the y-intercept first, then use the slope to find another point.',
      'category': 'Method',
    },
    {
      'question': 'What is the standard form of a linear equation?',
      'answer': 'Ax + By = C, where A, B, and C are constants.',
      'category': 'Formula',
    },
    {
      'question': 'When is a slope considered undefined?',
      'answer': 'When the line is perfectly vertical, resulting in division by zero.',
      'category': 'Concept',
    },
    {
      'question': 'What is a zero slope?',
      'answer': 'A perfectly horizontal line, where y is constant and does not change.',
      'category': 'Theory',
    },
  ];

  int _currentIndex = 0;
  bool _isFlipped = false;

  // Pile counts (Red, Yellow, Green)
  int _redCount = 0;
  int _yellowCount = 0;
  int _greenCount = 0;

  // Swipe / Drag gesture offsets
  double _dragX = 0.0;
  double _dragY = 0.0;

  // Controller for flip animation
  late AnimationController _flipController;

  @override
  void initState() {
    super.initState();
    _flipController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
  }

  @override
  void dispose() {
    _flipController.dispose();
    super.dispose();
  }

  void _toggleFlip() {
    setState(() {
      _isFlipped = !_isFlipped;
      if (_isFlipped) {
        _flipController.forward();
      } else {
        _flipController.reverse();
      }
    });
  }

  void _nextCard() {
    setState(() {
      _currentIndex = (_currentIndex + 1) % _flashcards.length;
      _isFlipped = false;
      _flipController.reverse();
      _dragX = 0.0;
      _dragY = 0.0;
    });
  }

  void _prevCard() {
    setState(() {
      _currentIndex = (_currentIndex - 1 + _flashcards.length) % _flashcards.length;
      _isFlipped = false;
      _flipController.reverse();
      _dragX = 0.0;
      _dragY = 0.0;
    });
  }

  void _handleDragEnd() {
    if (_dragX < -100) {
      // Swiped Left: Red Pile ("I don't know it")
      setState(() {
        _redCount++;
      });
      _nextCard();
    } else if (_dragX > 100) {
      // Swiped Right: Green Pile ("I know it")
      setState(() {
        _greenCount++;
      });
      _nextCard();
    } else if (_dragY < -100 && _dragX.abs() < 100) {
      // Swiped Up: Yellow Pile ("Unsure")
      setState(() {
        _yellowCount++;
      });
      _nextCard();
    } else {
      // Snap back to resting state
      setState(() {
        _dragX = 0.0;
        _dragY = 0.0;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final activeCard = _flashcards[_currentIndex];
    final nextIndex = (_currentIndex + 1) % _flashcards.length;
    final nextCard = _flashcards[nextIndex];

    // Determine current gesture classification overlays
    String swipeOverlayText = 'I don’t know it';
    Color swipeOverlayColor = const Color(0xD8FF5C5C); // custom-Red-85%
    Color currentBorderColor = const Color(0x66FF5C5C); // custom-Red-40%

    if (_dragX > 15) {
      swipeOverlayText = 'I know it';
      swipeOverlayColor = const Color(0xD84EC485); // custom-Green-85%
      currentBorderColor = const Color(0x664EC485); // custom-Green-40%
    } else if (_dragY < -15 && _dragX.abs() < 15) {
      swipeOverlayText = 'Unsure';
      swipeOverlayColor = const Color(0xD8FFB02E); // custom-Yellow-85%
      currentBorderColor = const Color(0x66FFB02E); // custom-Yellow-40%
    }

    return Scaffold(
      backgroundColor: const Color(0xFF000408),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final screenWidth = constraints.maxWidth;
            final screenHeight = constraints.maxHeight;

            // Responsive dimensions:
            final double cardWidth = screenWidth < 375 ? (screenWidth - 32) : 343;
            // Proportional card height to prevent overlaps on short screen ratios
            final double cardHeight = min(540.0, screenHeight - 240.0);

            return Container(
              width: double.infinity,
              height: double.infinity,
              color: const Color(0xFF000408),
              child: Stack(
                alignment: Alignment.topCenter,
                children: [
                  // 1. Header controls (Back, 1/12 Indicator, Options)
                  Positioned(
                    left: 0,
                    right: 0,
                    top: min(24.0, screenHeight * 0.03),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          GestureDetector(
                            onTap: () => Navigator.pop(context),
                            child: Container(
                              width: 44,
                              height: 44,
                              decoration: ShapeDecoration(
                                color: Colors.white.withValues(alpha: 0.04) /* input */,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(9999),
                                ),
                              ),
                              child: const Center(
                                child: Icon(
                                  Icons.arrow_back_ios_new_rounded,
                                  size: 16,
                                  color: Color(0xFFFAFAFA),
                                ),
                              ),
                            ),
                          ),
                          Expanded(
                            child: Text(
                              '${_currentIndex + 1}/${_flashcards.length}',
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                color: Color(0xFFFAFAFA) /* foreground */,
                                fontSize: 16,
                                fontFamily: 'Urbanist',
                                fontWeight: FontWeight.w400,
                                height: 1.50,
                              ),
                            ),
                          ),
                          Container(
                            width: 44,
                            height: 44,
                            decoration: ShapeDecoration(
                              color: Colors.white.withValues(alpha: 0.04) /* input */,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(9999),
                              ),
                            ),
                            child: const Center(
                              child: Icon(
                                Icons.more_horiz_rounded,
                                size: 20,
                                color: Color(0xFFFAFAFA),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  // 2. Navigation progress accent bar
                  Positioned(
                    left: 16,
                    right: 16,
                    top: min(84.0, screenHeight * 0.1),
                    child: Container(
                      height: 4,
                      clipBehavior: Clip.antiAlias,
                      decoration: ShapeDecoration(
                        color: const Color(0xFF18181B) /* primary-foreground */,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(9999),
                        ),
                      ),
                      child: LayoutBuilder(
                          builder: (context, progressConstraints) {
                            final progressWidth = progressConstraints.maxWidth;
                            return Stack(
                              children: [
                                Positioned(
                                  left: 0,
                                  top: 0,
                                  child: AnimatedContainer(
                                    duration: const Duration(milliseconds: 200),
                                    width: progressWidth * ((_currentIndex + 1) / _flashcards.length),
                                    height: 16,
                                    clipBehavior: Clip.antiAlias,
                                    decoration: const BoxDecoration(
                                      color: Color(0xFFA1AD98) /* accent */,
                                    ),
                                  ),
                                ),
                              ],
                            );
                          }
                      ),
                    ),
                  ),

                  // 3. Card Stack + Pile values layer
                  Positioned(
                    left: 0,
                    right: 0,
                    top: min(104.0, screenHeight * 0.13),
                    bottom: 120, // leave space for bottom action panel
                    child: Center(
                      child: Container(
                        width: cardWidth,
                        child: Stack(
                          clipBehavior: Clip.none,
                          children: [
                            // Pile counts headers (Red, Yellow, Green)
                            Positioned(
                              left: 0,
                              top: 0,
                              right: 0,
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  // Red indicator
                                  Container(
                                    width: 40,
                                    padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
                                    decoration: ShapeDecoration(
                                      color: const Color(0x66FF5C5C) /* custom-Red-40% */,
                                      shape: RoundedRectangleBorder(
                                        side: const BorderSide(
                                          width: 1,
                                          color: Color(0x66FF5C5C) /* custom-Red-40% */,
                                        ),
                                        borderRadius: BorderRadius.circular(9999),
                                      ),
                                    ),
                                    child: Center(
                                      child: Text(
                                        '+$_redCount',
                                        textAlign: TextAlign.center,
                                        style: const TextStyle(
                                          color: Color(0xFFFAFAFA) /* foreground */,
                                          fontSize: 14,
                                          fontFamily: 'Urbanist',
                                          fontWeight: FontWeight.w500,
                                          height: 1,
                                        ),
                                      ),
                                    ),
                                  ),
                                  // Yellow indicator
                                  Container(
                                    width: 40,
                                    padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
                                    decoration: ShapeDecoration(
                                      shape: RoundedRectangleBorder(
                                        side: const BorderSide(
                                          width: 1,
                                          color: Color(0x66FFB02E) /* custom-Yellow-40% */,
                                        ),
                                        borderRadius: BorderRadius.circular(9999),
                                      ),
                                    ),
                                    child: Center(
                                      child: Text(
                                        '$_yellowCount',
                                        textAlign: TextAlign.center,
                                        style: const TextStyle(
                                          color: Color(0xFFFAFAFA) /* foreground */,
                                          fontSize: 14,
                                          fontFamily: 'Urbanist',
                                          fontWeight: FontWeight.w500,
                                          height: 1,
                                        ),
                                      ),
                                    ),
                                  ),
                                  // Green indicator
                                  Container(
                                    width: 40,
                                    padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
                                    decoration: ShapeDecoration(
                                      shape: RoundedRectangleBorder(
                                        side: const BorderSide(
                                          width: 1,
                                          color: Color(0x664EC485) /* custom-green-40% */,
                                        ),
                                        borderRadius: BorderRadius.circular(9999),
                                      ),
                                    ),
                                    child: Center(
                                      child: Text(
                                        '$_greenCount',
                                        textAlign: TextAlign.center,
                                        style: const TextStyle(
                                          color: Color(0xFFFAFAFA) /* foreground */,
                                          fontSize: 14,
                                          fontFamily: 'Urbanist',
                                          fontWeight: FontWeight.w500,
                                          height: 1,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            // Base Card (Next card centered underneath, straight with zero rotation)
                            Positioned(
                              left: 0,
                              right: 0,
                              top: 43.58,
                              child: Container(
                                width: cardWidth,
                                height: cardHeight,
                                padding: const EdgeInsets.symmetric(horizontal: 32),
                                decoration: ShapeDecoration(
                                  color: Colors.white.withValues(alpha: 0.02) /* input */,
                                  shape: RoundedRectangleBorder(
                                    side: BorderSide(
                                      width: 1,
                                      color: const Color(0xFFFAFAFA).withValues(alpha: 0.08),
                                    ),
                                    borderRadius: BorderRadius.circular(16),
                                  ),
                                ),
                                child: Center(
                                  child: Text(
                                    nextCard['question']!,
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      color: const Color(0xFFFAFAFA).withValues(alpha: 0.25) /* foreground */,
                                      fontSize: 16,
                                      fontFamily: 'Urbanist',
                                      fontWeight: FontWeight.w500,
                                      height: 1.40,
                                    ),
                                  ),
                                ),
                              ),
                            ),

                            // Active Foreground Card (Gesture-controlled, tilted at -0.03 by default when static)
                            Positioned(
                              left: _dragX != 0.0 ? _dragX : -2.0,
                              top: _dragY != 0.0 ? 43.58 + _dragY : 43.58,
                              child: GestureDetector(
                                onTap: _toggleFlip,
                                onPanUpdate: (details) {
                                  setState(() {
                                    _dragX += details.delta.dx;
                                    _dragY += details.delta.dy;
                                  });
                                },
                                onPanEnd: (details) {
                                  _handleDragEnd();
                                },
                                child: Transform(
                                  transform: Matrix4.identity()
                                    ..translate(0.0, 0.0)
                                    ..rotateZ(_dragX != 0.0 ? (-0.03 + (_dragX * -0.0012)) : -0.03),
                                  alignment: Alignment.center,
                                  child: AnimatedBuilder(
                                    animation: _flipController,
                                    builder: (context, child) {
                                      final flipValue = _flipController.value * pi;
                                      final showBack = flipValue > pi / 2;

                                      return Transform(
                                        transform: Matrix4.identity()
                                          ..setEntry(3, 2, 0.001) // perspective
                                          ..rotateY(flipValue),
                                        alignment: Alignment.center,
                                        child: Container(
                                          width: cardWidth,
                                          height: cardHeight,
                                          padding: const EdgeInsets.symmetric(horizontal: 32),
                                          decoration: ShapeDecoration(
                                            color: Colors.white.withValues(alpha: 0.04) /* input */,
                                            shape: RoundedRectangleBorder(
                                              side: BorderSide(
                                                width: 1,
                                                color: currentBorderColor,
                                              ),
                                              borderRadius: BorderRadius.circular(16),
                                            ),
                                          ),
                                          child: showBack
                                              ? Transform(
                                                  transform: Matrix4.identity()..rotateY(pi),
                                                  alignment: Alignment.center,
                                                  child: Stack(
                                                    children: [
                                                      // Answer Text
                                                      Center(
                                                        child: Text(
                                                          activeCard['answer']!,
                                                          textAlign: TextAlign.center,
                                                          style: const TextStyle(
                                                            color: Color(0xFFFAFAFA) /* foreground */,
                                                            fontSize: 20,
                                                            fontFamily: 'Urbanist',
                                                            fontWeight: FontWeight.w600,
                                                            height: 1.40,
                                                          ),
                                                        ),
                                                      ),
                                                      // Category badge
                                                      Positioned(
                                                        left: 0,
                                                        right: 0,
                                                        top: 24,
                                                        child: Center(
                                                          child: Container(
                                                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
                                                            decoration: ShapeDecoration(
                                                              color: Colors.white.withValues(alpha: 0.04) /* input */,
                                                              shape: RoundedRectangleBorder(
                                                                borderRadius: BorderRadius.circular(9999),
                                                              ),
                                                            ),
                                                            child: const Text(
                                                              'Answer',
                                                              style: TextStyle(
                                                                color: Color(0xFFFAFAFA) /* foreground */,
                                                                fontSize: 14,
                                                                fontFamily: 'Urbanist',
                                                                fontWeight: FontWeight.w500,
                                                                height: 1.43,
                                                              ),
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                )
                                              : Stack(
                                                  children: [
                                                    // Question Text
                                                    Center(
                                                      child: Text(
                                                        activeCard['question']!,
                                                        textAlign: TextAlign.center,
                                                        style: const TextStyle(
                                                          color: Color(0xFFFAFAFA) /* foreground */,
                                                          fontSize: 20,
                                                          fontFamily: 'Urbanist',
                                                          fontWeight: FontWeight.w600,
                                                          height: 1.40,
                                                        ),
                                                      ),
                                                    ),
                                                    // Category badge
                                                    Positioned(
                                                      left: 0,
                                                      right: 0,
                                                      top: 24,
                                                      child: Center(
                                                        child: Container(
                                                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
                                                          decoration: ShapeDecoration(
                                                            color: Colors.white.withValues(alpha: 0.04) /* input */,
                                                            shape: RoundedRectangleBorder(
                                                              borderRadius: BorderRadius.circular(9999),
                                                            ),
                                                          ),
                                                          child: Text(
                                                            activeCard['category']!,
                                                            style: const TextStyle(
                                                              color: Color(0xFFFAFAFA) /* foreground */,
                                                              fontSize: 14,
                                                              fontFamily: 'Urbanist',
                                                              fontWeight: FontWeight.w500,
                                                              height: 1.43,
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                    // Swipe helper status text
                                                    Positioned(
                                                      left: 0,
                                                      right: 0,
                                                      bottom: 40,
                                                      child: Center(
                                                        child: Text(
                                                          swipeOverlayText,
                                                          textAlign: TextAlign.center,
                                                          style: TextStyle(
                                                            color: swipeOverlayColor,
                                                            fontSize: 24,
                                                            fontFamily: 'Urbanist',
                                                            fontWeight: FontWeight.w600,
                                                            height: 1.33,
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                        ),
                                      );
                                    },
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),

                  // 4. Bottom action panel (Tap to flip, Prev / Next button navigation, indicator)
                  Positioned(
                    left: 0,
                    right: 0,
                    bottom: 0,
                    child: Container(
                      padding: const EdgeInsets.only(top: 16),
                      decoration: const BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment(0.50, 0.00),
                          end: Alignment(0.50, 1.00),
                          colors: [Color(0x00000408), Color(0xFF000408)],
                        ),
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                // Prev Button
                                GestureDetector(
                                  onTap: _prevCard,
                                  child: Opacity(
                                    opacity: 0.50,
                                    child: Container(
                                      width: 44,
                                      height: 44,
                                      decoration: ShapeDecoration(
                                        color: Colors.white.withValues(alpha: 0.04) /* input */,
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(9999),
                                        ),
                                      ),
                                      child: const Center(
                                        child: Icon(
                                          Icons.arrow_back_rounded,
                                          size: 18,
                                          color: Color(0xFFFAFAFA),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                // Flip Text Button
                                GestureDetector(
                                  onTap: _toggleFlip,
                                  child: Text(
                                    _isFlipped ? 'Tap the card to flip to question' : 'Tap the card to flip it',
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      color: Colors.white.withValues(alpha: 0.70) /* muted-foreground */,
                                      fontSize: 12,
                                      fontFamily: 'Urbanist',
                                      fontWeight: FontWeight.w400,
                                      height: 1.33,
                                    ),
                                  ),
                                ),
                                // Next Button
                                GestureDetector(
                                  onTap: _nextCard,
                                  child: Container(
                                    width: 44,
                                    height: 44,
                                    decoration: ShapeDecoration(
                                      color: Colors.white.withValues(alpha: 0.04) /* input */,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(9999),
                                      ),
                                    ),
                                    child: const Center(
                                      child: Icon(
                                        Icons.arrow_forward_rounded,
                                        size: 18,
                                        color: Color(0xFFFAFAFA),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(
                            width: double.infinity,
                            height: 34,
                            child: Stack(
                              children: [
                                Positioned(
                                  left: screenWidth * 0.3,
                                  right: screenWidth * 0.3,
                                  top: 26,
                                  child: Container(
                                    height: 5,
                                    decoration: ShapeDecoration(
                                      color: const Color(0xFFFAFAFA) /* foreground */,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(100),
                                      ),
                                    ),
                                  ),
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
            );
          },
        ),
      ),
    );
  }
}
