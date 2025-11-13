import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:balbal/constants/colors.dart';
import 'package:balbal/screens/about_screen.dart';
import 'package:balbal/screens/profile_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;
  GoogleMapController? _mapController;
  final TextEditingController _searchController = TextEditingController();
  Set<Marker> _markers = {};
  List<Map<String, dynamic>> _filteredShops = [];

  static const CameraPosition _initialPosition = CameraPosition(
    target: LatLng(-6.2088, 106.8456), // Jakarta coordinates
    zoom: 13,
  );

  // 10 Tire Repair Shops Data (Tambal Ban) around Jakarta
  final List<Map<String, dynamic>> _tireShops = [
    {
      'id': '1',
      'name': 'Tambal Ban Jaya Abadi',
      'address': 'Jl. Sudirman No. 45, Jakarta Pusat',
      'lat': -6.2088,
      'lng': 106.8456,
      'rating': 4.5,
      'distance': '0.5 km',
      'phone': '021-1234567',
      'hours': '08:00 - 20:00',
    },
    {
      'id': '2',
      'name': 'Bengkel Ban Sejahtera',
      'address': 'Jl. Gatot Subroto No. 123, Jakarta Selatan',
      'lat': -6.2150,
      'lng': 106.8520,
      'rating': 4.8,
      'distance': '1.2 km',
      'phone': '021-2345678',
      'hours': '07:00 - 22:00',
    },
    {
      'id': '3',
      'name': 'Tambal Ban Express 24 Jam',
      'address': 'Jl. Rasuna Said No. 78, Jakarta Selatan',
      'lat': -6.2220,
      'lng': 106.8400,
      'rating': 4.7,
      'distance': '1.8 km',
      'phone': '021-3456789',
      'hours': '24 Jam',
    },
    {
      'id': '4',
      'name': 'Ban & Velg Makmur',
      'address': 'Jl. Thamrin No. 56, Jakarta Pusat',
      'lat': -6.1950,
      'lng': 106.8230,
      'rating': 4.3,
      'distance': '2.0 km',
      'phone': '021-4567890',
      'hours': '08:00 - 18:00',
    },
    {
      'id': '5',
      'name': 'Tambal Ban Cepat Kilat',
      'address': 'Jl. Kuningan Raya No. 34, Jakarta Selatan',
      'lat': -6.2380,
      'lng': 106.8300,
      'rating': 4.6,
      'distance': '2.5 km',
      'phone': '021-5678901',
      'hours': '06:00 - 21:00',
    },
    {
      'id': '6',
      'name': 'Bengkel Tubeless Mandiri',
      'address': 'Jl. Jend. Sudirman No. 234, Jakarta Pusat',
      'lat': -6.1880,
      'lng': 106.8600,
      'rating': 4.4,
      'distance': '3.1 km',
      'phone': '021-6789012',
      'hours': '08:00 - 19:00',
    },
    {
      'id': '7',
      'name': 'Tambal Ban Profesional',
      'address': 'Jl. Casablanca No. 88, Jakarta Selatan',
      'lat': -6.2250,
      'lng': 106.8430,
      'rating': 4.9,
      'distance': '1.5 km',
      'phone': '021-7890123',
      'hours': '07:00 - 20:00',
    },
    {
      'id': '8',
      'name': 'Ban Service Center',
      'address': 'Jl. MT Haryono No. 101, Jakarta Timur',
      'lat': -6.2450,
      'lng': 106.8700,
      'rating': 4.2,
      'distance': '3.8 km',
      'phone': '021-8901234',
      'hours': '08:00 - 17:00',
    },
    {
      'id': '9',
      'name': 'Tambal Ban Sentosa',
      'address': 'Jl. Satrio No. 12, Jakarta Selatan',
      'lat': -6.2180,
      'lng': 106.8150,
      'rating': 4.5,
      'distance': '2.3 km',
      'phone': '021-9012345',
      'hours': '07:00 - 19:00',
    },
    {
      'id': '10',
      'name': 'Bengkel Ban Merdeka',
      'address': 'Jl. Merdeka No. 67, Jakarta Pusat',
      'lat': -6.1750,
      'lng': 106.8270,
      'rating': 4.1,
      'distance': '4.2 km',
      'phone': '021-0123456',
      'hours': '08:00 - 18:00',
    },
  ];

  @override
  void initState() {
    super.initState();
    _filteredShops = List.from(_tireShops);
    _createMarkers();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _createMarkers() {
    _markers = _tireShops.map((shop) {
      return Marker(
        markerId: MarkerId(shop['id']),
        position: LatLng(shop['lat'], shop['lng']),
        infoWindow: InfoWindow(
          title: shop['name'],
          snippet: '⭐ ${shop['rating']} • ${shop['distance']}',
        ),
        icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueAzure),
        onTap: () => _onMarkerTapped(shop),
      );
    }).toSet();
  }

  void _onMarkerTapped(Map<String, dynamic> shop) {
    _mapController?.animateCamera(
      CameraUpdate.newLatLngZoom(LatLng(shop['lat'], shop['lng']), 16),
    );
    _showShopDetailBottomSheet(shop);
  }

  void _showShopDetailBottomSheet(Map<String, dynamic> shop) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => _buildShopDetailSheet(shop),
    );
  }

  Widget _buildShopDetailSheet(Map<String, dynamic> shop) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.65,
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(24),
          topRight: Radius.circular(24),
        ),
      ),
      child: Column(
        children: [
          // Handle bar
          Container(
            margin: const EdgeInsets.only(top: 12, bottom: 8),
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: Colors.grey.shade300,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Shop icon and name
                  Row(
                    children: [
                      Container(
                        width: 70,
                        height: 70,
                        decoration: BoxDecoration(
                          color: AppColors.primary.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Icon(
                          Icons.build_circle,
                          size: 40,
                          color: AppColors.primary,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              shop['name'],
                              style: const TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: AppColors.textPrimary,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Row(
                              children: [
                                RatingBarIndicator(
                                  rating: shop['rating'],
                                  itemBuilder: (context, index) => const Icon(
                                    Icons.star,
                                    color: Colors.amber,
                                  ),
                                  itemCount: 5,
                                  itemSize: 18,
                                  direction: Axis.horizontal,
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  shop['rating'].toString(),
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.textPrimary,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  // Divider
                  Divider(height: 1, color: Colors.grey.shade200),
                  const SizedBox(height: 24),
                  // Address
                  _buildInfoRow(
                    icon: Icons.location_on,
                    title: 'Alamat',
                    content: shop['address'],
                  ),
                  const SizedBox(height: 20),
                  // Distance
                  _buildInfoRow(
                    icon: Icons.directions_car,
                    title: 'Jarak',
                    content: shop['distance'],
                  ),
                  const SizedBox(height: 20),
                  // Phone
                  _buildInfoRow(
                    icon: Icons.phone,
                    title: 'Nomor Telepon',
                    content: shop['phone'],
                  ),
                  const SizedBox(height: 20),
                  // Operating Hours
                  _buildInfoRow(
                    icon: Icons.access_time,
                    title: 'Jam Operasional',
                    content: shop['hours'],
                  ),
                  const SizedBox(height: 32),
                  // Action buttons
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: () {
                            // Get directions logic
                            Navigator.pop(context);
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Membuka navigasi...'),
                                duration: Duration(seconds: 2),
                              ),
                            );
                          },
                          icon: const Icon(Icons.directions, size: 20),
                          label: const Text(
                            'Petunjuk Arah',
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.primary,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            elevation: 0,
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () {
                            // Call logic
                            Navigator.pop(context);
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  'Menghubungi ${shop['phone']}...',
                                ),
                                duration: const Duration(seconds: 2),
                              ),
                            );
                          },
                          icon: const Icon(Icons.phone, size: 20),
                          label: const Text(
                            'Telepon',
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          style: OutlinedButton.styleFrom(
                            foregroundColor: AppColors.primary,
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            side: const BorderSide(
                              color: AppColors.primary,
                              width: 1.5,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  // WhatsApp button
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton.icon(
                      onPressed: () {
                        // WhatsApp logic
                        Navigator.pop(context);
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Membuka WhatsApp...'),
                            duration: Duration(seconds: 2),
                          ),
                        );
                      },
                      icon: const Icon(Icons.chat, size: 20),
                      label: const Text(
                        'Chat via WhatsApp',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: const Color(0xFF25D366),
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        side: const BorderSide(
                          color: Color(0xFF25D366),
                          width: 1.5,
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

  Widget _buildInfoRow({
    required IconData icon,
    required String title,
    required String content,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: AppColors.lightGray,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, size: 20, color: AppColors.primary),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: AppColors.textSecondary,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                content,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                  color: AppColors.textPrimary,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  void _onSearchChanged(String query) {
    setState(() {
      if (query.isEmpty) {
        _filteredShops = List.from(_tireShops);
        _markers = _tireShops.map((shop) {
          return Marker(
            markerId: MarkerId(shop['id']),
            position: LatLng(shop['lat'], shop['lng']),
            infoWindow: InfoWindow(
              title: shop['name'],
              snippet: '⭐ ${shop['rating']} • ${shop['distance']}',
            ),
            icon: BitmapDescriptor.defaultMarkerWithHue(
              BitmapDescriptor.hueAzure,
            ),
            onTap: () => _onMarkerTapped(shop),
          );
        }).toSet();
      } else {
        _filteredShops = _tireShops.where((shop) {
          final searchLower = query.toLowerCase();
          final nameLower = shop['name'].toString().toLowerCase();
          final addressLower = shop['address'].toString().toLowerCase();
          return nameLower.contains(searchLower) ||
              addressLower.contains(searchLower);
        }).toList();

        _markers = _filteredShops.map((shop) {
          return Marker(
            markerId: MarkerId(shop['id']),
            position: LatLng(shop['lat'], shop['lng']),
            infoWindow: InfoWindow(
              title: shop['name'],
              snippet: '⭐ ${shop['rating']} • ${shop['distance']}',
            ),
            icon: BitmapDescriptor.defaultMarkerWithHue(
              BitmapDescriptor.hueRed,
            ),
            onTap: () => _onMarkerTapped(shop),
          );
        }).toSet();

        // Move camera to first result if available
        if (_filteredShops.isNotEmpty) {
          final firstShop = _filteredShops.first;
          _mapController?.animateCamera(
            CameraUpdate.newLatLngZoom(
              LatLng(firstShop['lat'], firstShop['lng']),
              15,
            ),
          );
        }
      }
    });
  }

  void _onMapCreated(GoogleMapController controller) {
    _mapController = controller;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: _selectedIndex == 0
          ? _buildMapView()
          : _selectedIndex == 1
          ? _buildExploreView()
          : const ProfileScreen(),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        type: BottomNavigationBarType.fixed,
        selectedItemColor: AppColors.primary,
        unselectedItemColor: AppColors.textSecondary,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.map), label: 'Peta'),
          BottomNavigationBarItem(icon: Icon(Icons.explore), label: 'Jelajah'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profil'),
        ],
      ),
    );
  }

  Widget _buildMapView() {
    return Stack(
      children: [
        // Google Map
        GoogleMap(
          onMapCreated: _onMapCreated,
          initialCameraPosition: _initialPosition,
          markers: _markers,
          myLocationButtonEnabled: true,
          myLocationEnabled: true,
          zoomControlsEnabled: false,
        ),
        // Search bar
        Positioned(
          top: 50,
          left: 16,
          right: 16,
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: TextField(
              controller: _searchController,
              onChanged: _onSearchChanged,
              decoration: InputDecoration(
                hintText: 'Cari tempat tambal ban...',
                hintStyle: const TextStyle(color: AppColors.textHint),
                prefixIcon: const Icon(
                  Icons.search,
                  color: AppColors.textSecondary,
                ),
                suffixIcon: _searchController.text.isNotEmpty
                    ? IconButton(
                        icon: const Icon(
                          Icons.clear,
                          color: AppColors.textSecondary,
                        ),
                        onPressed: () {
                          _searchController.clear();
                          _onSearchChanged('');
                        },
                      )
                    : null,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide.none,
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
              ),
            ),
          ),
        ),
        // Explore Map section
        Positioned(
          bottom: 0,
          left: 0,
          right: 0,
          child: Container(
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(24),
                topRight: Radius.circular(24),
              ),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.all(20),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        _searchController.text.isEmpty
                            ? 'Bengkel Terdekat'
                            : 'Hasil Pencarian (${_filteredShops.length})',
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      TextButton(
                        onPressed: () {
                          setState(() {
                            _selectedIndex = 1;
                          });
                        },
                        child: const Text(
                          'Lihat Semua',
                          style: TextStyle(
                            color: AppColors.primary,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  height: 140,
                  child: _filteredShops.isEmpty
                      ? const Center(
                          child: Padding(
                            padding: EdgeInsets.all(20),
                            child: Text(
                              'Tidak ada hasil ditemukan',
                              style: TextStyle(
                                color: AppColors.textSecondary,
                                fontSize: 14,
                              ),
                            ),
                          ),
                        )
                      : ListView.builder(
                          scrollDirection: Axis.horizontal,
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          itemCount: _filteredShops.length > 5
                              ? 5
                              : _filteredShops.length,
                          itemBuilder: (context, index) {
                            final shop = _filteredShops[index];
                            return _buildShopCard(shop);
                          },
                        ),
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildShopCard(Map<String, dynamic> shop) {
    return GestureDetector(
      onTap: () => _onMarkerTapped(shop),
      child: Container(
        width: 220,
        margin: const EdgeInsets.only(right: 12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.lightGray, width: 1),
        ),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 60,
                decoration: BoxDecoration(
                  color: AppColors.primary.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Center(
                  child: Icon(
                    Icons.build_circle,
                    size: 32,
                    color: AppColors.primary,
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                shop['name'],
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 4),
              Row(
                children: [
                  RatingBarIndicator(
                    rating: shop['rating'],
                    itemBuilder: (context, index) =>
                        const Icon(Icons.star, color: Colors.amber),
                    itemCount: 5,
                    itemSize: 14,
                    direction: Axis.horizontal,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    shop['rating'].toString(),
                    style: const TextStyle(
                      fontSize: 12,
                      color: AppColors.textSecondary,
                    ),
                  ),
                  const Spacer(),
                  Text(
                    shop['distance'],
                    style: const TextStyle(
                      fontSize: 11,
                      color: AppColors.textSecondary,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildExploreView() {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Jelajah',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: ListView.builder(
                itemCount: _tireShops.length,
                itemBuilder: (context, index) {
                  final shop = _tireShops[index];
                  return Card(
                    margin: const EdgeInsets.only(bottom: 12),
                    child: ListTile(
                      leading: Container(
                        width: 50,
                        height: 50,
                        decoration: BoxDecoration(
                          color: AppColors.primary.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Icon(
                          Icons.build_circle,
                          color: AppColors.primary,
                        ),
                      ),
                      title: Text(
                        shop['name'],
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: 4),
                          Row(
                            children: [
                              const Icon(
                                Icons.star,
                                size: 16,
                                color: Colors.amber,
                              ),
                              Text(' ${shop['rating']}'),
                              const SizedBox(width: 12),
                              const Icon(
                                Icons.location_on,
                                size: 14,
                                color: AppColors.textSecondary,
                              ),
                              Text(
                                ' ${shop['distance']}',
                                style: const TextStyle(fontSize: 12),
                              ),
                            ],
                          ),
                          const SizedBox(height: 2),
                          Text(
                            shop['address'],
                            style: const TextStyle(
                              fontSize: 11,
                              color: AppColors.textSecondary,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                      onTap: () {
                        setState(() {
                          _selectedIndex = 0;
                        });
                        Future.delayed(const Duration(milliseconds: 100), () {
                          _onMarkerTapped(shop);
                        });
                      },
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
