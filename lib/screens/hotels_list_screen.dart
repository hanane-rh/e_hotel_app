import 'package:flutter/material.dart';
import '../models/hotel.dart';
import '../services/json_service.dart';
import 'hotel_detail_screen.dart';

class HotelsListScreen extends StatefulWidget {
  const HotelsListScreen({super.key});

  @override
  State<HotelsListScreen> createState() => _HotelsListScreenState();
}

class _HotelsListScreenState extends State<HotelsListScreen> {
  List<Hotel> hotels = [];
  bool _isLoading = true;
  bool _hasError = false;

  @override
  void initState() {//Elle appelle loadHotels() pour charger les données des hôtels dès que l'écran est affiché.
    super.initState();
    loadHotels();
  }

  void loadHotels() async {
    try {
      final loaded = await JsonService.loadHotels();
      setState(() {
        hotels = loaded;
        _isLoading = false;
        _hasError = loaded.isEmpty;
      });
    } catch (e) {
      print('Error loading hotels: $e');
      setState(() {
        _isLoading = false;
        _hasError = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0D1B2A),
      appBar: AppBar(//Contient :bouton retour +titre "Hotels"
        backgroundColor: const Color(0xFF0D1B2A),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new,
              color: Color(0xFF8899AA), size: 18),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Hotels',
          style: TextStyle(
            color: Color(0xFFF0E6D3),
            fontSize: 18,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      body: _isLoading
      /*body: _isLoading
    ? (UI loading)
    : _hasError
        ? (UI erreur)
        : (UI liste)
    */
          ? const Center(
              child: CircularProgressIndicator(color: Color(0xFFC9A84C)),
            )
          : _hasError
              ? const Center(
                  child: Text(
                    'Could not load hotels.\nCheck that assets/hotels.json exists.',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Color(0xFF8899AA), fontSize: 14),
                  ),
                )
              : ListView.builder(//cas succés : affiche la liste des hôtels
                  padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
                  itemCount: hotels.length,//nombre d’hôtels
                  itemBuilder: (context, index) {//Flutter va répéter ça pour chaque hôtel
                    final hotel = hotels[index];
                    return _HotelCard(
                      hotel: hotel,
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => HotelDetailScreen(hotel: hotel),
                        ),
                      ),
                    );
                  },
                ),
    );
  }
}

class _HotelCard extends StatelessWidget {
  final Hotel hotel;
  final VoidCallback onTap;

  const _HotelCard({required this.hotel, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(//Toute la carte devient cliquable
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),//Ajoute espace entre les cartes
        decoration: BoxDecoration(
          color: const Color(0xFF162232),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: const Color(0xFF1E3048)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image
            ClipRRect(
              borderRadius:
                  const BorderRadius.vertical(top: Radius.circular(16)),
              child: Stack(
                children: [
                  Image.asset(
                    hotel.image,
                    height: 180,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(
                      height: 180,
                      color: const Color(0xFF1A3A4A),
                      child: const Center(
                        child: Icon(Icons.hotel,
                            size: 48, color: Color(0xFF2A5A6A)),
                      ),
                    ),
                  ),
                  // Rating badge
                  Positioned(
                    top: 12,
                    right: 12,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 5),
                      decoration: BoxDecoration(
                        color: const Color(0xFF0D1B2A).withOpacity(0.85),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.star_rounded,
                              color: Color(0xFFC9A84C), size: 14),
                          const SizedBox(width: 4),
                          Text(
                            hotel.rating.toString(),
                            style: const TextStyle(
                              color: Color(0xFFF0E6D3),
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Info
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          hotel.name,
                          style: const TextStyle(
                            color: Color(0xFFF0E6D3),
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      RichText(
                        text: TextSpan(
                          children: [
                            TextSpan(
                              text: '${hotel.price} DA',
                              style: const TextStyle(
                                color: Color(0xFFC9A84C),
                                fontSize: 15,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const TextSpan(
                              text: '/night',
                              style: TextStyle(
                                color: Color(0xFF8899AA),
                                fontSize: 11,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      const Icon(Icons.location_on_outlined,
                          color: Color(0xFF8899AA), size: 13),
                      const SizedBox(width: 4),
                      Text(
                        hotel.city,
                        style: const TextStyle(
                          color: Color(0xFF8899AA),
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Text(
                    hotel.description,
                    style: const TextStyle(
                      color: Color(0xFF667788),
                      fontSize: 12,
                      height: 1.5,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 14),
                  SizedBox(
                    width: double.infinity,
                    height: 42,
                    child: ElevatedButton(
                      onPressed: onTap,
                      style: ElevatedButton.styleFrom(
                        backgroundColor:
                            const Color(0xFFC9A84C).withOpacity(0.12),
                        foregroundColor: const Color(0xFFC9A84C),
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                          side: const BorderSide(
                              color: Color(0xFFC9A84C), width: 1),
                        ),
                      ),
                      child: const Text(
                        'View Details',
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 13,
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
    );
  }
}