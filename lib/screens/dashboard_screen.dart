import 'package:flutter/material.dart';
import '../models/hotel.dart';
import '../services/json_service.dart';
import '../screens/hotel_detail_screen.dart';
import '../screens/hotels_list_screen.dart';
import '../screens/login_screen.dart';
import '../screens/profile_sheet.dart';
import '../constants/app_colors.dart';
import '../widgets/dashboard_search_bar.dart';
import '../widgets/dashboard_widgets.dart';
import '../widgets/contact_section.dart';
import '../constants/app_colors.dart';

class DashboardScreen extends StatefulWidget {
  final String userName;
  const DashboardScreen({super.key, this.userName = 'Traveler'});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen>
    with TickerProviderStateMixin {
  List<Hotel> hotels = [];
  bool _isLoading = true;

  late AnimationController _fadeController;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _fadeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );
    _fadeAnimation =
        CurvedAnimation(parent: _fadeController, curve: Curves.easeOut);
    _loadHotels();
  }

  @override
  void dispose() {
    _fadeController.dispose();
    super.dispose();
  }

  Future<void> _loadHotels() async {
    try {
      final loaded = await JsonService.loadHotels();
      if (mounted) {
        setState(() {
          hotels = loaded;
          _isLoading = false;
        });
        _fadeController.forward();
      }
    } catch (_) {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  void _showLogoutDialog() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: kSurface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text('Log out',
            style: TextStyle(color: kTextPrimary, fontWeight: FontWeight.w700)),
        content: const Text('Are you sure you want to log out?',
            style: TextStyle(color: kTextSecondary)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel',
                style: TextStyle(color: kTextSecondary)),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: kAccent,
              foregroundColor: kBg,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10)),
            ),
            onPressed: () {
              Navigator.pop(context);
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (_) => const LoginScreen()),
                (route) => false,
              );
            },
            child: const Text('Log out',
                style: TextStyle(fontWeight: FontWeight.w700)),
          ),
        ],
      ),
    );
  }

  void _showProfileSheet() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (_) => ProfileBottomSheet(userName: widget.userName),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBg,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(child: _buildTopBar()),
            SliverToBoxAdapter(
                child: WelcomeBanner(userName: widget.userName)),
            SliverToBoxAdapter(child: DashboardSearchBar(hotels: hotels)),
            SliverToBoxAdapter(
              child: SectionHeader(
                title: 'Featured hotels',
                onSeeAll: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (_) => const HotelsListScreen()),
                ),
              ),
            ),
            SliverToBoxAdapter(child: _buildHorizontalHotels()),
            const SliverToBoxAdapter(child: SizedBox(height: 26)),
            const SliverToBoxAdapter(child: WhyChooseUs()),
            const SliverToBoxAdapter(
                child: SectionHeader(title: 'Contact us')),
            const SliverToBoxAdapter(child: ContactSection()),
            const SliverToBoxAdapter(child: SizedBox(height: 32)),
          ],
        ),
      ),
    );
  }

  // ── TOP BAR ────────────────────────────────────────────────────────────────
  Widget _buildTopBar() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
      child: Row(
        children: [
          Row(
            children: [
             Image.asset(
  'assets/images/logo.png',
  width: 50,
  height: 50,
  color: Colors.transparent,
  colorBlendMode: BlendMode.multiply,
),
              const SizedBox(width: 10),
              const Text(
                'StayNest',
                style: TextStyle(
                  color: kTextPrimary,
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 0.4,
                ),
              ),
            ],
          ),
          const Spacer(),
          IconButton(
            onPressed: _showLogoutDialog,
            icon: const Icon(Icons.logout_rounded,
                color: kTextSecondary, size: 22),
            tooltip: 'Log out',
          ),
          const SizedBox(width: 4),
          GestureDetector(
            onTap: _showProfileSheet,
            child: Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                color: kSurfaceAlt,
                shape: BoxShape.circle,
                border: Border.all(color: kAccent, width: 2),
              ),
              child: Center(
               child: Icon(
               Icons.person, // 
               color: kAccent,
              size: 22,
               ),
               ),

            ),
          ),
        ],
      ),
    );
  }

  // ── FEATURED HOTELS ────────────────────────────────────────────────────────
  Widget _buildHorizontalHotels() {
    if (_isLoading) {
      return const SizedBox(
        height: 240,
        child: Center(child: CircularProgressIndicator(color: kAccent)),
      );
    }
    if (hotels.isEmpty) {
      return const SizedBox(
        height: 240,
        child: Center(
            child: Text('No hotels found.',
                style: TextStyle(color: kTextSecondary))),
      );
    }
    return FadeTransition(
      opacity: _fadeAnimation,
      child: SizedBox(
        height: 260,
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 20),
          itemCount: hotels.length,
          itemBuilder: (context, index) {
            final hotel = hotels[index];
            return HorizontalHotelCard(
              hotel: hotel,
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (_) => HotelDetailScreen(hotel: hotel)),
              ),
            );
          },
        ),
      ),
    );
  }
}