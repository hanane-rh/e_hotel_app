import 'package:flutter/material.dart';
import '../models/hotel.dart';
import '../screens/hotel_detail_screen.dart';
import '../constants/app_colors.dart';

// ── SEARCH BAR ────────────────────────────────────────────────────────────────
class DashboardSearchBar extends StatefulWidget {
  final List<Hotel> hotels;

  const DashboardSearchBar({super.key, required this.hotels});

  @override
  State<DashboardSearchBar> createState() => _DashboardSearchBarState();
}

class _DashboardSearchBarState extends State<DashboardSearchBar> {
  final TextEditingController _controller = TextEditingController();
  final FocusNode _focusNode = FocusNode();
  String _query = '';

  @override
  void initState() {
    super.initState();
    _focusNode.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  List<Hotel> get _results {
    if (_query.trim().isEmpty) return [];
    final q = _query.trim().toLowerCase();
    return widget.hotels.where((h) {
      return h.name.toLowerCase().contains(q) ||
          h.city.toLowerCase().contains(q) ||
          h.description.toLowerCase().contains(q);
    }).toList();
  }

  void _clear() {
    _controller.clear();
    setState(() => _query = '');
    _focusNode.unfocus();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── Input ──────────────────────────────────────────────────────
          AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            height: 50,
            decoration: BoxDecoration(
              color: kSurface,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: _focusNode.hasFocus
                    ? kAccent.withOpacity(0.7)
                    : kSurfaceAlt,
                width: _focusNode.hasFocus ? 1.5 : 1.0,
              ),
            ),
            child: Row(
              children: [
                const SizedBox(width: 16),
                Icon(Icons.search_rounded,
                    color: _focusNode.hasFocus ? kAccent : kTextSecondary,
                    size: 20),
                const SizedBox(width: 12),
                Expanded(
                  child: TextField(
                    controller: _controller,
                    focusNode: _focusNode,
                    style:
                        const TextStyle(color: kTextPrimary, fontSize: 14),
                    decoration: const InputDecoration(
                      hintText: 'Search hotels, cities…',
                      hintStyle:
                          TextStyle(color: kTextSecondary, fontSize: 14),
                      border: InputBorder.none,
                      isDense: true,
                    ),
                    onChanged: (v) => setState(() => _query = v),
                  ),
                ),
                if (_query.isNotEmpty)
                  GestureDetector(
                    onTap: _clear,
                    child: Container(
                      margin: const EdgeInsets.all(8),
                      padding: const EdgeInsets.all(5),
                      decoration: BoxDecoration(
                        color: kSurfaceAlt,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Icon(Icons.close_rounded,
                          color: kTextSecondary, size: 14),
                    ),
                  )
                else
                  Container(
                    margin: const EdgeInsets.all(7),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 10, vertical: 7),
                    decoration: BoxDecoration(
                      color: kAccent.withOpacity(0.12),
                      borderRadius: BorderRadius.circular(9),
                      border: Border.all(color: kAccent.withOpacity(0.35)),
                    ),
                    child:
                        const Icon(Icons.tune_rounded, color: kAccent, size: 15),
                  ),
              ],
            ),
          ),

          // ── Results dropdown ──────────────────────────────────────────
          if (_query.trim().isNotEmpty)
            Container(
              margin: const EdgeInsets.only(top: 6),
              decoration: BoxDecoration(
                color: kSurface,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: kSurfaceAlt),
              ),
              child: _results.isEmpty
                  ? const Padding(
                      padding: EdgeInsets.all(18),
                      child: Row(
                        children: [
                          Icon(Icons.search_off_rounded,
                              color: kTextSecondary, size: 16),
                          SizedBox(width: 10),
                          Text('No hotels found.',
                              style: TextStyle(
                                  color: kTextSecondary, fontSize: 13)),
                        ],
                      ),
                    )
                  : ListView.separated(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      itemCount:
                          _results.length > 6 ? 6 : _results.length,
                      separatorBuilder: (_, __) => const Divider(
                          height: 1, color: kSurfaceAlt,
                          indent: 16, endIndent: 16),
                      itemBuilder: (context, index) {
                        final hotel = _results[index];
                        return _SearchResultTile(
                          hotel: hotel,
                          query: _query,
                          onTap: () {
                            _clear();
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) =>
                                    HotelDetailScreen(hotel: hotel),
                              ),
                            );
                          },
                        );
                      },
                    ),
            ),
        ],
      ),
    );
  }
}

// ── SEARCH RESULT TILE ────────────────────────────────────────────────────────
class _SearchResultTile extends StatelessWidget {
  final Hotel hotel;
  final String query;
  final VoidCallback onTap;

  const _SearchResultTile(
      {required this.hotel, required this.query, required this.onTap});

  TextSpan _highlight(String text, String q) {
    final lower = text.toLowerCase();
    final lq = q.toLowerCase();
    final idx = lower.indexOf(lq);
    if (idx == -1) {
      return TextSpan(
          text: text,
          style: const TextStyle(color: kTextPrimary, fontSize: 13));
    }
    return TextSpan(children: [
      TextSpan(
          text: text.substring(0, idx),
          style: const TextStyle(color: kTextPrimary, fontSize: 13)),
      TextSpan(
          text: text.substring(idx, idx + q.length),
          style: const TextStyle(
              color: kAccent, fontSize: 13, fontWeight: FontWeight.w700)),
      TextSpan(
          text: text.substring(idx + q.length),
          style: const TextStyle(color: kTextPrimary, fontSize: 13)),
    ]);
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        child: Row(
          children: [
            Container(
              width: 34,
              height: 34,
              decoration: BoxDecoration(
                color: kAccent.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: kAccent.withOpacity(0.2)),
              ),
              child:
                  const Icon(Icons.hotel_rounded, color: kAccent, size: 16),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  RichText(text: _highlight(hotel.name, query)),
                  const SizedBox(height: 2),
                  Row(
                    children: [
                      const Icon(Icons.location_on_outlined,
                          color: kTextSecondary, size: 10),
                      const SizedBox(width: 3),
                      Text(hotel.city,
                          style: const TextStyle(
                              color: kTextSecondary, fontSize: 11)),
                    ],
                  ),
                ],
              ),
            ),
            Text('${hotel.price} DA',
                style: const TextStyle(
                    color: kAccent,
                    fontSize: 12,
                    fontWeight: FontWeight.w700)),
          ],
        ),
      ),
    );
  }
}