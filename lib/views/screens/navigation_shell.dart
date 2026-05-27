import 'package:flutter/material.dart';
import 'dashboard_screen.dart';
import 'meetings_screen.dart';

class NavigationShell extends StatefulWidget {
  const NavigationShell({Key? key}) : super(key: key);

  @override
  State<NavigationShell> createState() => _NavigationShellState();
}

class _NavigationShellState extends State<NavigationShell> {
  int _selectedIndex = 0; // Default active tab: Dashboard Screen

  final List<Widget> _pages = [
    const DashboardScreen(), // Index 0: Dashboard (Home)
    const _ComingSoonScreen(title: 'Library'), // Index 1: Library Grid
    const MeetingsScreen(), // Index 2: Meetings (Graduation Cap!)
    const _ComingSoonScreen(title: 'Analytics'), // Index 3: Statistics
    const _ComingSoonScreen(title: 'Profile'), // Index 4: User Profile
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF000408),
      body: Stack(
        children: [
          // Indexed Stack preserves state of both views as you switch!
          IndexedStack(
            index: _selectedIndex,
            children: _pages,
          ),

          // Persistent Floating Bottom Navigation Bar (Mirroring screenshot design!)
          Positioned(
            left: 24,
            right: 24,
            bottom: 30,
            child: Container(
              height: 72,
              decoration: BoxDecoration(
                color: const Color(0xFF10141A).withOpacity(0.85),
                borderRadius: BorderRadius.circular(100),
                border: Border.all(
                  color: const Color(0xFFFAFAFA).withOpacity(0.08),
                  width: 1.0,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.4),
                    blurRadius: 20,
                    offset: const Offset(0, 10),
                  )
                ],
              ),
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  // Tab 0: Home / Dashboard Screen
                  _buildNavItem(
                    icon: Icons.home_rounded,
                    isActive: _selectedIndex == 0,
                    onTap: () => setState(() => _selectedIndex = 0),
                  ),
                  // Tab 1: Library / Grid View
                  _buildNavItem(
                    icon: Icons.grid_view_rounded,
                    isActive: _selectedIndex == 1,
                    onTap: () => setState(() => _selectedIndex = 1),
                  ),
                  // Tab 2: Meetings Screen (Graduation Cap from your mockup!)
                  _buildNavItem(
                    icon: Icons.school_rounded,
                    isActive: _selectedIndex == 2,
                    onTap: () => setState(() => _selectedIndex = 2),
                  ),
                  // Tab 3: Stats / Analytics Screen
                  _buildNavItem(
                    icon: Icons.analytics_outlined,
                    isActive: _selectedIndex == 3,
                    onTap: () => setState(() => _selectedIndex = 3),
                  ),
                  // Tab 4: User Profile Avatar
                  GestureDetector(
                    onTap: () => setState(() => _selectedIndex = 4),
                    child: Container(
                      width: 38,
                      height: 38,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: const Color(0xFFFAFAFA).withOpacity(0.08),
                        border: Border.all(
                          color: _selectedIndex == 4 
                              ? const Color(0xFFA1AD98) 
                              : const Color(0xFFFAFAFA).withOpacity(0.1),
                          width: 1.5,
                        ),
                      ),
                      child: const Center(
                        child: Text(
                          'E',
                          style: TextStyle(
                            color: Color(0xFFFAFAFA),
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            fontFamily: 'Urbanist',
                          ),
                        ),
                      ),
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

  Widget _buildNavItem({
    required IconData icon,
    required bool isActive,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(10),
        decoration: isActive
            ? BoxDecoration(
                color: const Color(0xFFFAFAFA).withOpacity(0.08),
                borderRadius: BorderRadius.circular(16),
              )
            : null,
        child: Icon(
          icon,
          color: isActive ? const Color(0xFFFAFAFA) : const Color(0xFFFAFAFA).withOpacity(0.4),
          size: 22,
        ),
      ),
    );
  }
}

// Subtle, clean Coming Soon view for other tabs
class _ComingSoonScreen extends StatelessWidget {
  final String title;
  const _ComingSoonScreen({Key? key, required this.title}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF000408),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.hourglass_empty_rounded,
              size: 48,
              color: const Color(0xFFFAFAFA).withOpacity(0.1),
            ),
            const SizedBox(height: 16),
            Text(
              '$title Space',
              style: const TextStyle(
                color: Color(0xFFFAFAFA),
                fontSize: 18,
                fontWeight: FontWeight.bold,
                fontFamily: 'Urbanist',
              ),
            ),
            const SizedBox(height: 6),
            Text(
              'Interactive mockup coming soon.',
              style: TextStyle(
                color: const Color(0xFFFAFAFA).withOpacity(0.4),
                fontSize: 13,
                fontFamily: 'Urbanist',
              ),
            ),
          ],
        ),
      ),
    );
  }
}
