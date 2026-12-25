import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:rafigni_navigation_app/presentation/widgets/ui_elements/rafigni_shimmer.dart';

class RafigniMap extends StatefulWidget {
  final List<Map<String, dynamic>> checkpoints;
  final int currentCheckpointIndex;
  final double? initialLat;
  final double? initialLng;
  final bool isLoading;

  const RafigniMap({
    super.key,
    this.checkpoints = const [],
    this.currentCheckpointIndex = -1,
    this.initialLat,
    this.initialLng,
    this.isLoading = false,
  });

  @override
  State<RafigniMap> createState() => _RafigniMapState();
}

class _RafigniMapState extends State<RafigniMap> {
  GoogleMapController? _mapController;

  static const _defaultInitialPosition = CameraPosition(
    target: LatLng(36.7538, 3.0588), // Algiers
    zoom: 12,
  );

  @override
  Widget build(BuildContext context) {
    if (widget.isLoading) {
      return ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: RafigniShimmer(
          child: RafigniShimmer.skeleton(
            width: double.infinity,
            height: 280.h,
            borderRadius: 24,
          ),
        ),
      );
    }

    return Container(
      height: 280.h,
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 10,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: GoogleMap(
          initialCameraPosition: widget.initialLat != null
              ? CameraPosition(
                  target: LatLng(widget.initialLat!, widget.initialLng!),
                  zoom: 14,
                )
              : _defaultInitialPosition,
          onMapCreated: (controller) {
            _mapController = controller;
            _setMapStyle();
          },
          markers: _buildMarkers(),
          myLocationEnabled: true,
          myLocationButtonEnabled: false,
          zoomControlsEnabled: false,
          mapToolbarEnabled: false,
        ),
      ),
    );
  }

  void _setMapStyle() async {
    // Custom Mediterranean/Premium Darkish style
    const String mapStyle = '''
[
  {
    "elementType": "geometry",
    "stylers": [{"color": "#f5f5f5"}]
  },
  {
    "elementType": "labels.icon",
    "stylers": [{"visibility": "off"}]
  },
  {
    "elementType": "labels.text.fill",
    "stylers": [{"color": "#616161"}]
  },
  {
    "elementType": "labels.text.stroke",
    "stylers": [{"color": "#f5f5f5"}]
  },
  {
    "featureType": "administrative.land_parcel",
    "elementType": "labels.text.fill",
    "stylers": [{"color": "#bdbdbd"}]
  },
  {
    "featureType": "poi",
    "elementType": "geometry",
    "stylers": [{"color": "#eeeeee"}]
  },
  {
    "featureType": "poi",
    "elementType": "labels.text.fill",
    "stylers": [{"color": "#757575"}]
  },
  {
    "featureType": "road",
    "elementType": "geometry",
    "stylers": [{"color": "#ffffff"}]
  },
  {
    "featureType": "road.arterial",
    "elementType": "labels.text.fill",
    "stylers": [{"color": "#757575"}]
  },
  {
    "featureType": "road.highway",
    "elementType": "geometry",
    "stylers": [{"color": "#dadada"}]
  },
  {
    "featureType": "road.highway",
    "elementType": "labels.text.fill",
    "stylers": [{"color": "#616161"}]
  },
  {
    "featureType": "water",
    "elementType": "geometry",
    "stylers": [{"color": "#c9c9c9"}]
  },
  {
    "featureType": "water",
    "elementType": "labels.text.fill",
    "stylers": [{"color": "#9e9e9e"}]
  }
]
''';
    await _mapController?.setMapStyle(mapStyle);
  }

  Set<Marker> _buildMarkers() {
    final Set<Marker> markers = {};

    // 1. Show User Location (Static)
    if (widget.initialLat != null && widget.initialLng != null) {
      markers.add(
        Marker(
          markerId: const MarkerId('current_pos'),
          position: LatLng(widget.initialLat!, widget.initialLng!),
          icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueAzure),
          infoWindow: const InfoWindow(title: 'Your Location'),
        ),
      );
    }

    // 2. Show Checkpoints
    for (int i = 0; i < widget.checkpoints.length; i++) {
      final cp = widget.checkpoints[i];
      final isReached = i <= widget.currentCheckpointIndex;
      
      markers.add(
        Marker(
          markerId: MarkerId('checkpoint_$i'),
          position: LatLng(cp['latitude'] as double, cp['longitude'] as double),
          icon: BitmapDescriptor.defaultMarkerWithHue(
            isReached ? BitmapDescriptor.hueGreen : BitmapDescriptor.hueRed,
          ),
          infoWindow: InfoWindow(title: cp['name'] as String?),
        ),
      );
    }

    return markers;
  }
}
