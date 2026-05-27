import 'package:flutter/material.dart';
import 'dart:ui';

class PhotoItem {
  final String imageUrl;
  final String date;
  const PhotoItem({required this.imageUrl, required this.date});
}

class PhotoViewerPage extends StatefulWidget {
  const PhotoViewerPage({super.key});

  @override
  State<PhotoViewerPage> createState() => _PhotoViewerPageState();
}

class _PhotoViewerPageState extends State<PhotoViewerPage> {
  late final PageController _pageController;
  late final ScrollController _thumbController;

  int _currentIndex = 2;
  double _pageOffset = 2.0;

  final List<PhotoItem> _photos = const [
    PhotoItem(
      imageUrl: 'assets/images/photo1.png',
      date: 'Saturday\n28 Feb. 2026',
    ),
    PhotoItem(
      imageUrl: 'assets/images/photo1.png',
      date: 'Saturday\n28 Feb. 2026',
    ),
    PhotoItem(
      imageUrl: 'assets/images/photo1.png',
      date: 'Saturday\n28 Feb. 2026',
    ),
    PhotoItem(
      imageUrl: 'assets/images/photo1.png',
      date: 'Saturday\n28 Feb. 2026',
    ),
    PhotoItem(
      imageUrl: 'assets/images/photo1.png',
      date: 'Saturday\n28 Feb. 2026',
    ),
    PhotoItem(
      imageUrl: 'assets/images/photo1.png',
      date: 'Saturday\n28 Feb. 2026',
    ),
    PhotoItem(
      imageUrl: 'assets/images/photo1.png',
      date: 'Saturday\n28 Feb. 2026',
    ),
    PhotoItem(
      imageUrl: 'assets/images/photo1.png',
      date: 'Saturday\n28 Feb. 2026',
    ),
    PhotoItem(
      imageUrl: 'assets/images/photo1.png',
      date: 'Saturday\n28 Feb. 2026',
    ),
    PhotoItem(
      imageUrl: 'assets/images/photo1.png',
      date: 'Saturday\n28 Feb. 2026',
    ),
  ];

  static const double _centerScale = 1.0;
  static const double _sideScale = 0.82;
  static const double _centerOpacity = 1.0;
  static const double _sideOpacity = 0.38;
  static const double _thumbWidth = 52.0;
  static const double _thumbHeight = 58.0;
  static const double _thumbSpacing = 6.0;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(
      initialPage: _currentIndex,
      viewportFraction: 0.72,
    );
    _thumbController = ScrollController();
    _pageController.addListener(() {
      if (_pageController.page != null) {
        setState(() => _pageOffset = _pageController.page!);
      }
    });
  }

  @override
  void dispose() {
    _pageController.dispose();
    _thumbController.dispose();
    super.dispose();
  }

  void _onPageChanged(int index) {
    setState(() => _currentIndex = index);
    _scrollThumbToIndex(index);
  }

  void _goToPhoto(int index) {
    _pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 420),
      curve: Curves.easeOutCubic,
    );
  }

  void _scrollThumbToIndex(int index) {
    final offset = (index * (_thumbWidth + _thumbSpacing)) - 140.0;
    _thumbController.animateTo(
      offset.clamp(0.0, double.infinity),
      duration: const Duration(milliseconds: 320),
      curve: Curves.easeOutCubic,
    );
  }

  double _scaleForPage(int pageIndex) {
    final diff = (pageIndex - _pageOffset).abs();
    return lerpDouble(_centerScale, _sideScale, diff.clamp(0.0, 1.0))!;
  }

  double _opacityForPage(int pageIndex) {
    final diff = (pageIndex - _pageOffset).abs();
    return lerpDouble(_centerOpacity, _sideOpacity, diff.clamp(0.0, 1.0))!;
  }

  double _blurForPage(int pageIndex) {
    final diff = (pageIndex - _pageOffset).abs();
    return lerpDouble(0.0, 2.5, diff.clamp(0.0, 1.0))!;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0D0D0D),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildTopBar(),
            const SizedBox(height: 12),
            Expanded(child: _buildCarousel()),
            const SizedBox(height: 16),
            _buildThumbnailStrip(),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  Widget _buildTopBar() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(4, 8, 4, 0),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(
              Icons.arrow_back_ios_new_rounded,
              color: Colors.white,
              size: 20,
            ),
            onPressed: () => Navigator.maybePop(context),
          ),
          Expanded(
            child: Column(
              children: [
                Text(
                  _photos[_currentIndex].date.split('\n')[0],
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.3,
                  ),
                ),
                Text(
                  _photos[_currentIndex].date.split('\n')[1],
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.5),
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            icon: const Icon(
              Icons.more_vert_rounded,
              color: Colors.white,
              size: 22,
            ),
            onPressed: () {},
          ),
        ],
      ),
    );
  }

  Widget _buildCarousel() {
    return Stack(
      alignment: Alignment.topCenter,
      children: [
        // ── PageView ──────────────────────────────────────────────
        PageView.builder(
          controller: _pageController,
          itemCount: _photos.length,
          onPageChanged: _onPageChanged,
          itemBuilder: (context, index) {
            final scale = _scaleForPage(index);
            final opacity = _opacityForPage(index);
            final blur = _blurForPage(index);

            return GestureDetector(
              onTap: () => _goToPhoto(index),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
                child: Transform.scale(
                  scale: scale,
                  alignment: Alignment.center,
                  child: Opacity(
                    opacity: opacity,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(22),
                      child: Stack(
                        fit: StackFit.expand,
                        children: [
                          // Main asset image
                          Image.asset(
                            _photos[index].imageUrl,
                            fit: BoxFit.cover,
                            errorBuilder: (_, __, ___) => Container(
                              color: const Color(0xFF1E1E1E),
                              child: const Center(
                                child: Icon(
                                  Icons.broken_image_outlined,
                                  color: Colors.white24,
                                  size: 40,
                                ),
                              ),
                            ),
                          ),

                          // Blur overlay for non-center images
                          if (blur > 0.0)
                            Positioned.fill(
                              child: BackdropFilter(
                                filter: ImageFilter.blur(
                                  sigmaX: blur,
                                  sigmaY: blur,
                                ),
                                child: Container(
                                  color: Colors.black.withOpacity(0.08),
                                ),
                              ),
                            ),

                          // Bottom gradient for center image
                          if (index == _currentIndex)
                            Positioned(
                              left: 0,
                              right: 0,
                              bottom: 0,
                              height: 80,
                              child: DecoratedBox(
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    begin: Alignment.bottomCenter,
                                    end: Alignment.topCenter,
                                    colors: [
                                      Colors.black.withOpacity(0.45),
                                      Colors.transparent,
                                    ],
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
            );
          },
        ),

        // ── Glassmorphism counter badge ───────────────────────────
        Positioned(
          top: 16,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(40),
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.22),
                  borderRadius: BorderRadius.circular(40),
                  border: Border.all(
                    color: Colors.white.withOpacity(0.30),
                    width: 1.2,
                  ),
                ),
                child: Text(
                  'Photo ${_currentIndex + 1}/${_photos.length}',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 0.3,
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildThumbnailStrip() {
    return SizedBox(
      height: _thumbHeight + 8,
      child: ListView.builder(
        controller: _thumbController,
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: _photos.length,
        itemBuilder: (context, index) {
          final isSelected = index == _currentIndex;
          return GestureDetector(
            onTap: () => _goToPhoto(index),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 280),
              curve: Curves.easeOutCubic,
              width: _thumbWidth,
              height: _thumbHeight,
              margin: EdgeInsets.only(
                right: _thumbSpacing,
                top: isSelected ? 0 : 4,
                bottom: isSelected ? 0 : 4,
              ),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                border: isSelected
                    ? Border.all(color: Colors.white, width: 2.2)
                    : Border.all(color: Colors.transparent, width: 2.2),
                boxShadow: isSelected
                    ? [
                        BoxShadow(
                          color: Colors.white.withOpacity(0.25),
                          blurRadius: 8,
                          spreadRadius: 1,
                        ),
                      ]
                    : [],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: AnimatedOpacity(
                  duration: const Duration(milliseconds: 280),
                  opacity: isSelected ? 1.0 : 0.45,
                  child: Image.asset(
                    _photos[index].imageUrl,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) =>
                        Container(color: const Color(0xFF1E1E1E)),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
