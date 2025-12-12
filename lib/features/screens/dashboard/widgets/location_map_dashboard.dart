import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';
import 'package:latlong2/latlong.dart';

class DashboardLocationCard extends StatefulWidget {
  final bool isLoading;
  final VoidCallback? onTap; // optional full view map screen

  const DashboardLocationCard({
    super.key,
    required this.isLoading,
    this.onTap,
  });

  @override
  State<DashboardLocationCard> createState() => _DashboardLocationCardState();
}

class _DashboardLocationCardState extends State<DashboardLocationCard> {
  late Future<Position> _currentPosition;
  Future<String>? _currentAddress;
  bool _internalLoading = true;

  @override
  void initState() {
    super.initState();
    _initializeLocation();
  }

  Future<void> _initializeLocation() async {
    setState(() => _internalLoading = true);

    _currentPosition = _determinePosition();
    _currentAddress = _currentPosition.then(_getAddressFromPosition);

    await Future.delayed(const Duration(milliseconds: 500));

    if (mounted) setState(() => _internalLoading = false);
  }

  Future<Position> _determinePosition() async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) return Future.error("Location services disabled");

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission != LocationPermission.always &&
          permission != LocationPermission.whileInUse) {
        return Future.error("Location permission denied");
      }
    }

    return Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );
  }

  Future<String> _getAddressFromPosition(Position pos) async {
    try {
      final placemarks =
          await placemarkFromCoordinates(pos.latitude, pos.longitude);
      final p = placemarks.first;
      // 👉 THIS is the string you want
      return '${p.name}, ${p.locality}, ${p.administrativeArea}, ${p.country}';
    } catch (e) {
      return "Address not available";
    }
  }

  @override
  Widget build(BuildContext context) {
    if (widget.isLoading) {
      return Container(
        height: 220,
        decoration: BoxDecoration(
          color: Colors.grey[300],
          borderRadius: BorderRadius.circular(30),
        ),
      );
    }

    final card = Container(
      height: 220,
      decoration: BoxDecoration(
        color: Colors.black,
        borderRadius: BorderRadius.circular(30),
        boxShadow: const [
          BoxShadow(
            color: Colors.black26,
            blurRadius: 15,
            spreadRadius: 5,
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(30),
        child: _buildMapStack(context),
      ),
    );

    return widget.onTap == null
        ? card
        : InkWell(onTap: widget.onTap, borderRadius: BorderRadius.circular(30), child: card);
  }

  Widget _buildMapStack(BuildContext context) {
    final theme = Theme.of(context);

    if (_internalLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    return Stack(
      children: [
        // MAP VIEW
        FutureBuilder<Position>(
          future: _currentPosition,
          builder: (context, snapshot) {
            if (!snapshot.hasData) {
              return const Center(child: CircularProgressIndicator());
            }
            final pos = snapshot.data!;
            return FlutterMap(
              options: MapOptions(
                initialCenter: LatLng(pos.latitude, pos.longitude),
                minZoom: 16,
                maxZoom: 18,
              ),
              children: [
                TileLayer(
                  urlTemplate:
                      "https://tile.openstreetmap.org/{z}/{x}/{y}.png",
                ),
                MarkerLayer(markers: [
                  Marker(
                    width: 80,
                    height: 80,
                    point: LatLng(pos.latitude, pos.longitude),
                    child: const Icon(Icons.location_on,
                        color: Colors.red, size: 40),
                  )
                ])
              ],
            );
          },
        ),

        // ADDRESS OVERLAY ONLY (No Lat/Long)
        Positioned(
          bottom: 0,
          left: 0,
          right: 0,
          child: FutureBuilder<String>(
            future: _currentAddress,
            builder: (context, snapshot) {
              if (!snapshot.hasData) return const SizedBox.shrink();

              return Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.50),
                  borderRadius: const BorderRadius.only(
                    bottomLeft: Radius.circular(30),
                    bottomRight: Radius.circular(30),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    /// 🔥 HERE IS THE CURRENT LOCATION YOU NEEDED
                    Text(
                      snapshot.data!,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      "Current Location",
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: Colors.white70,
                      ),
                    ),
                    const SizedBox(height: 4),
                  ],
                ),
              );
            },
          ),
        )
      ],
    );
  }
}
