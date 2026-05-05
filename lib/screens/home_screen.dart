import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../widgets/calorie_tracker_card.dart';
import '../widgets/scan_history_item.dart';
import '../widgets/health_stat_card.dart';
import 'onboarding_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  Future<void> _signOut() async {
    await Supabase.instance.client.auth.signOut();
    if (mounted) {
      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(builder: (context) => const OnboardingScreen()),
        (route) => false,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFEDEEF2),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: CircleAvatar(
            backgroundColor: const Color(0xFF18B26B).withOpacity(0.1),
            child: const Icon(Icons.person, color: Color(0xFF18B26B)),
          ),
        ),
        title: Text(
          'NutriScan AI',
          style: GoogleFonts.inter(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: const Color(0xFF1D1E20),
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.settings_outlined, color: Color(0xFF1D1E20)),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 12),
            const CalorieTrackerCard(
              goal: 2000,
              consumed: 1550,
              protein: 95,
              carbs: 180,
              fat: 52,
            ),
            const SizedBox(height: 32),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Live Scan History',
                  style: GoogleFonts.inter(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF1D1E20),
                  ),
                ),
                TextButton(
                  onPressed: () {},
                  child: Text(
                    'View All',
                    style: GoogleFonts.inter(
                      color: const Color(0xFF18B26B),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            const ScanHistoryItem(
              title: 'Avocado Toast',
              kcal: 340,
              label: 'High Fiber',
              tag: 'Healthy',
            ),
            const ScanHistoryItem(
              title: 'Greek Yogurt',
              kcal: 180,
              label: 'High Protein',
              tag: 'Healthy',
            ),
            const ScanHistoryItem(
              title: 'Chocolate Bar',
              kcal: 210,
              label: 'Processed',
              tag: 'High Sugar',
              tagColor: Color(0xFFFFEBEE),
              tagTextColor: Color(0xFFE57373),
            ),
            const SizedBox(height: 32),
            Text(
              'Health Stats',
              style: GoogleFonts.inter(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: const Color(0xFF1D1E20),
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: const [
                Expanded(
                  child: HealthStatCard(
                    title: 'Hydration',
                    value: '1.2L',
                    subtitle: 'Goal 2.5L',
                    icon: Icons.water_drop_outlined,
                    iconColor: Color(0xFF42A5F5),
                    progress: 0.48,
                  ),
                ),
                SizedBox(width: 16),
                Expanded(
                  child: HealthStatCard(
                    title: 'Steps',
                    value: '8,432',
                    subtitle: '84%',
                    icon: Icons.directions_walk,
                    iconColor: Color(0xFF18B26B),
                    progress: 0.84,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 100), // Space for bottom nav and button
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: const Color(0xFF18B26B),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: const Icon(Icons.camera_alt_outlined, color: Colors.white),
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
            ),
          ],
        ),
        child: BottomNavigationBar(
          currentIndex: _currentIndex,
          onTap: (index) {
            setState(() {
              _currentIndex = index;
            });
            if (index == 2) {
              // Quick way to test profile/logout for now
              _signOut();
            }
          },
          selectedItemColor: const Color(0xFF18B26B),
          unselectedItemColor: const Color(0xFF8F959E),
          showSelectedLabels: true,
          showUnselectedLabels: true,
          type: BottomNavigationBarType.fixed,
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home_filled),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.qr_code_scanner),
              label: 'Scan',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person_outline),
              label: 'Profile',
            ),
          ],
        ),
      ),
    );
  }
}

