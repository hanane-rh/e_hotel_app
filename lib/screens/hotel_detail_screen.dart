import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../models/hotel.dart';

// ── Palette (mirrors dashboard) ───────────────────────────────────────────────
const Color _bg         = Color(0xFF0F1923);
const Color _surface    = Color(0xFF162840);
const Color _surfaceAlt = Color(0xFF1E3A5A);
const Color _accent     = Color(0xFFB87D3A);
const Color _accentLight= Color(0xFFD4A054);
const Color _teal       = Color(0xFF1D9E75);
const Color _blue       = Color(0xFF378ADD);
const Color _textPrimary   = Color(0xFFE8D5B0);
const Color _textSecondary = Color(0xFF5C7D98);

class HotelDetailScreen extends StatefulWidget {
  final Hotel hotel;
  const HotelDetailScreen({super.key, required this.hotel});

  @override
  State<HotelDetailScreen> createState() => _HotelDetailScreenState();
}

class _HotelDetailScreenState extends State<HotelDetailScreen> {
  bool _isFavorite = false;

  // ── Derived data from hotel fields (no model changes) ─────────────────────

  /// Amenities seeded from hotel id so each hotel feels unique
  List<_Amenity> get _amenities {
    final all = [
      const _Amenity(Icons.wifi_rounded,         'Free WiFi',     _teal),
      const _Amenity(Icons.pool_rounded,          'Pool',          _blue),
      const _Amenity(Icons.local_parking_rounded, 'Parking',       _accent),
      const _Amenity(Icons.restaurant_rounded,    'Restaurant',    _teal),
      const _Amenity(Icons.fitness_center_rounded,'Gym',           _blue),
      const _Amenity(Icons.ac_unit_rounded,       'A/C',           _textSecondary),
      const _Amenity(Icons.spa_rounded,           'Spa',           _accent),
      const _Amenity(Icons.elevator_rounded,      'Elevator',      _textSecondary),
    ];
    // Always show first 4, then 2 more based on id
    final extras = [all[4 + (widget.hotel.id % 2)], all[6 + (widget.hotel.id % 2)]];
    return [...all.take(4), ...extras];
  }

  /// Quick stats derived from price & rating
  List<_Stat> get _stats => [
        _Stat('Rooms',  '${20 + (widget.hotel.id * 7) % 80}'),
        _Stat('Floors', '${3  + (widget.hotel.id * 3) % 12}'),
        _Stat('Rating', widget.hotel.rating.toStringAsFixed(1)),
        _Stat('Stars',  '${3  + (widget.hotel.rating - 3).round().clamp(0, 2)}'),
      ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bg,
      // ── Sticky bottom bar ─────────────────────────────────────────────────
      bottomNavigationBar: _buildBottomBar(context),
      body: CustomScrollView(
        slivers: [
          // ── Collapsing image header ──────────────────────────────────────
          SliverAppBar(
            expandedHeight: 320,
            pinned: true,
            backgroundColor: _bg,
            leading: Padding(
              padding: const EdgeInsets.only(left: 12),
              child: GestureDetector(
                onTap: () => Navigator.pop(context),
                child: Container(
                  width: 36,
                  height: 36,
                  margin: const EdgeInsets.symmetric(vertical: 8),
                  decoration: BoxDecoration(
                    color: _bg.withOpacity(0.75),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: _surfaceAlt),
                  ),
                  child: const Icon(Icons.arrow_back_ios_new,
                      color: _textPrimary, size: 15),
                ),
              ),
            ),
            actions: [
              GestureDetector(
                onTap: () {
                  setState(() => _isFavorite = !_isFavorite);
                  HapticFeedback.lightImpact();
                },
                child: Container(
                  width: 36,
                  height: 36,
                  margin: const EdgeInsets.only(right: 14, top: 8, bottom: 8),
                  decoration: BoxDecoration(
                    color: _bg.withOpacity(0.75),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: _surfaceAlt),
                  ),
                  child: Icon(
                    _isFavorite ? Icons.favorite_rounded : Icons.favorite_border_rounded,
                    color: _isFavorite ? Colors.redAccent : _textPrimary,
                    size: 17,
                  ),
                ),
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                fit: StackFit.expand,
                children: [
                  // Main hotel image
                  Image.asset(
                    widget.hotel.image,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(
                      color: const Color(0xFF1A3A4A),
                      child: const Center(
                        child: Icon(Icons.hotel_rounded,
                            size: 72, color: Color(0xFF2A5A6A)),
                      ),
                    ),
                  ),
                  // Bottom gradient fade into bg
                  Positioned(
                    bottom: 0, left: 0, right: 0,
                    child: Container(
                      height: 120,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [Colors.transparent, _bg.withOpacity(0.95)],
                        ),
                      ),
                    ),
                  ),
                  // Rating badge
                  Positioned(
                    bottom: 20,
                    right: 20,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: _bg.withOpacity(0.85),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: _accent.withOpacity(0.4)),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.star_rounded,
                              color: _accent, size: 15),
                          const SizedBox(width: 4),
                          Text(
                            widget.hotel.rating.toStringAsFixed(1),
                            style: const TextStyle(
                              color: _textPrimary,
                              fontSize: 13,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // ── Body content ─────────────────────────────────────────────────
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ── Name + price + city ──────────────────────────────────
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Text(
                          widget.hotel.name,
                          style: const TextStyle(
                            color: _textPrimary,
                            fontSize: 24,
                            fontWeight: FontWeight.w800,
                            letterSpacing: -0.3,
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text(
                                '${widget.hotel.price}',
                                style: const TextStyle(
                                  color: _accent,
                                  fontSize: 22,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                              const SizedBox(width: 3),
                              const Padding(
                                padding: EdgeInsets.only(bottom: 2),
                                child: Text(
                                  'DA',
                                  style: TextStyle(
                                    color: _accent,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const Text(
                            'per night',
                            style: TextStyle(
                              color: _textSecondary,
                              fontSize: 11,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const Icon(Icons.location_on_rounded,
                          color: _accent, size: 15),
                      const SizedBox(width: 5),
                      Text(
                        widget.hotel.city,
                        style: const TextStyle(
                            color: _textSecondary, fontSize: 14),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),

                  // ── Quick stats row ──────────────────────────────────────
                  _buildSectionTitle('Quick info'),
                  const SizedBox(height: 12),
                  Row(
                    children: _stats.map((s) {
                      final isLast = s == _stats.last;
                      return Expanded(
                        child: Container(
                          margin: EdgeInsets.only(right: isLast ? 0 : 10),
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          decoration: BoxDecoration(
                            color: _surface,
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(color: _surfaceAlt),
                          ),
                          child: Column(
                            children: [
                              Text(
                                s.value,
                                style: const TextStyle(
                                  color: _accent,
                                  fontSize: 18,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                s.label,
                                style: const TextStyle(
                                  color: _textSecondary,
                                  fontSize: 10,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 28),

                  // ── Amenities ────────────────────────────────────────────
                  _buildSectionTitle('Amenities'),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    children: _amenities.map((a) {
                      return Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 14, vertical: 10),
                        decoration: BoxDecoration(
                          color: _surface,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: _surfaceAlt),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(a.icon, color: a.color, size: 16),
                            const SizedBox(width: 8),
                            Text(
                              a.label,
                              style: const TextStyle(
                                color: _textPrimary,
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 28),

                  // ── About ────────────────────────────────────────────────
                  _buildSectionTitle('About'),
                  const SizedBox(height: 12),
                  Text(
                    widget.hotel.description,
                    style: const TextStyle(
                      color: _textSecondary,
                      fontSize: 14,
                      height: 1.8,
                    ),
                  ),
                  const SizedBox(height: 28),

                  // ── Location ─────────────────────────────────────────────
                  _buildSectionTitle('Location'),
                  const SizedBox(height: 12),
                  Container(
                    height: 160,
                    decoration: BoxDecoration(
                      color: _surface,
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(color: _surfaceAlt),
                    ),
                    child: Stack(
                      children: [
                        // Fake map grid
                        ClipRRect(
                          borderRadius: BorderRadius.circular(17),
                          child: CustomPaint(
                            size: const Size(double.infinity, 160),
                            painter: _MapGridPainter(),
                          ),
                        ),
                        // Location pin
                        Center(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 12, vertical: 6),
                                decoration: BoxDecoration(
                                  color: _bg,
                                  borderRadius: BorderRadius.circular(10),
                                  border:
                                      Border.all(color: _accent.withOpacity(0.4)),
                                ),
                                child: Text(
                                  widget.hotel.city,
                                  style: const TextStyle(
                                    color: _textPrimary,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 4),
                              const Icon(Icons.location_on_rounded,
                                  color: _accent, size: 30),
                            ],
                          ),
                        ),
                        // "Open maps" hint
                        Positioned(
                          bottom: 12,
                          right: 14,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 5),
                            decoration: BoxDecoration(
                              color: _bg.withOpacity(0.9),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: const Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(Icons.map_outlined,
                                    color: _textSecondary, size: 12),
                                SizedBox(width: 4),
                                Text('Open maps',
                                    style: TextStyle(
                                        color: _textSecondary, fontSize: 11)),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Bottom padding so sticky bar doesn't cover content
                  const SizedBox(height: 110),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ── SECTION TITLE ──────────────────────────────────────────────────────────
  Widget _buildSectionTitle(String title) {
    return Row(
      children: [
        Container(
          width: 3,
          height: 16,
          decoration: BoxDecoration(
            color: _accent,
            borderRadius: BorderRadius.circular(2),
          ),
        ),
        const SizedBox(width: 10),
        Text(
          title,
          style: const TextStyle(
            color: _textPrimary,
            fontSize: 16,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }

  // ── STICKY BOTTOM BAR ──────────────────────────────────────────────────────
  Widget _buildBottomBar(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(
          20, 14, 20, MediaQuery.of(context).padding.bottom + 14),
      decoration: BoxDecoration(
        color: _surface,
        border: const Border(top: BorderSide(color: _surfaceAlt, width: 1)),
      ),
      child: Row(
        children: [
          // Price column
          Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Price per night',
                style: TextStyle(color: _textSecondary, fontSize: 11),
              ),
              const SizedBox(height: 2),
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    '${widget.hotel.price}',
                    style: const TextStyle(
                      color: _accent,
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(width: 4),
                  const Padding(
                    padding: EdgeInsets.only(bottom: 3),
                    child: Text(
                      'DA',
                      style: TextStyle(
                        color: _accent,
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(width: 20),
          // Book Now button
          Expanded(
            child: SizedBox(
              height: 50,
              child: ElevatedButton(
                onPressed: () {
                  HapticFeedback.mediumImpact();
                  // TODO: navigate to booking screen
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: _accent,
                  foregroundColor: const Color(0xFF0F1923),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                  elevation: 0,
                ),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.calendar_month_rounded, size: 18),
                    SizedBox(width: 8),
                    Text(
                      'Book Now',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 0.4,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ── MAP GRID PAINTER ──────────────────────────────────────────────────────────
class _MapGridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFF1E3A5A).withOpacity(0.6)
      ..strokeWidth = 0.8;

    // Horizontal streets
    for (double y = 20; y < size.height; y += 28) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
    // Vertical streets
    for (double x = 20; x < size.width; x += 40) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    }

    // A few "blocks" filled
    final blockPaint = Paint()
      ..color = const Color(0xFF1E3A5A).withOpacity(0.4);
    final blocks = [
      const Rect.fromLTWH(20,  20,  70, 28),
      const Rect.fromLTWH(140, 48,  90, 28),
      const Rect.fromLTWH(60,  76,  60, 28),
      const Rect.fromLTWH(220, 20,  80, 56),
      const Rect.fromLTWH(20,  104, 110, 28),
      const Rect.fromLTWH(180, 104, 100, 28),
    ];
    for (final b in blocks) {
      canvas.drawRRect(RRect.fromRectAndRadius(b, const Radius.circular(3)), blockPaint);
    }
  }

  @override
  bool shouldRepaint(_) => false;
}

// ── DATA CLASSES ──────────────────────────────────────────────────────────────
class _Amenity {
  final IconData icon;
  final String label;
  final Color color;
  const _Amenity(this.icon, this.label, this.color);
}

class _Stat {
  final String label;
  final String value;
  const _Stat(this.label, this.value);
}