import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

import '../api.dart';
import '../config.dart';
import '../format.dart';
import 'ad_detail_screen.dart';

class MapScreen extends StatefulWidget {
  const MapScreen({super.key});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  List<Map<String, dynamic>> markers = [];
  Map<String, dynamic>? selected;
  String? error;

  @override
  void initState() {
    super.initState();
    load();
  }

  Future<void> load() async {
    try {
      final value = await fetchAdMap();
      if (mounted) setState(() => markers = value);
    } catch (e) {
      if (mounted) setState(() => error = e.toString());
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Xarita')),
      body: error != null
          ? Center(child: Text(error!))
          : Stack(
              children: [
                FlutterMap(
                  options: const MapOptions(
                    initialCenter: LatLng(mapLat, mapLng),
                    initialZoom: 13,
                  ),
                  children: [
                    TileLayer(
                      urlTemplate:
                          'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                      userAgentPackageName: 'uz.chustelon.chust_elon',
                    ),
                    MarkerLayer(
                      markers: markers.map((item) {
                        return Marker(
                          point: LatLng(
                            (item['latitude'] as num).toDouble(),
                            (item['longitude'] as num).toDouble(),
                          ),
                          width: 40,
                          height: 40,
                          child: GestureDetector(
                            onTap: () => setState(() => selected = item),
                            child: const Icon(
                              Icons.location_on,
                              color: Color(0xFF2563EB),
                              size: 36,
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ],
                ),
                if (selected != null)
                  Positioned(
                    left: 16,
                    right: 16,
                    bottom: 24,
                    child: Card(
                      child: ListTile(
                        title: Text(selected!['title'] as String),
                        subtitle: Text(
                          formatPrice(
                            selected!['price'] as num,
                            selected!['priceCurrency'] as String? ?? 'UZS',
                            selected!['priceNegotiable'] as bool? ?? false,
                          ),
                        ),
                        trailing: const Icon(Icons.chevron_right),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => AdDetailScreen(
                                adId: selected!['id'] as String,
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
              ],
            ),
    );
  }
}
