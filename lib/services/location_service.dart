// lib/services/location_service.dart

import 'package:geolocator/geolocator.dart';

class LocationService {
  static Future<Position> getCurrentLocation() async {
    bool serviceEnabled;
    LocationPermission permission;

    // Cek apakah layanan GPS aktif
    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      throw Exception(
        'Layanan lokasi/GPS tidak aktif. Harap aktifkan GPS Anda.',
      );
    }

    // Cek & minta izin lokasi
    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        throw Exception(
          'Izin akses lokasi ditolak. Mohon berikan izin lokasi untuk melanjutkan.',
        );
      }
    }

    if (permission == LocationPermission.deniedForever) {
      throw Exception(
        'Izin lokasi ditolak secara permanen. Buka Pengaturan untuk mengaktifkan izin.',
      );
    }

    try {
      return await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );
    } catch (e) {
      throw Exception('Gagal mendapatkan lokasi: $e');
    }
  }

  static String formatCoordinate(double value, {int decimals = 6}) {
    return value.toStringAsFixed(decimals);
  }
}
