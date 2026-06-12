// lib/utils/date_helper.dart

class DateHelper {
  /// Format: "Jumat, 13 Jun 2025 • 14:32"
  static String formatDateTime(String isoString) {
    try {
      final dt = DateTime.parse(isoString).toLocal();
      const days = [
        'Senin',
        'Selasa',
        'Rabu',
        'Kamis',
        'Jumat',
        'Sabtu',
        'Minggu'
      ];
      const months = [
        '',
        'Jan',
        'Feb',
        'Mar',
        'Apr',
        'Mei',
        'Jun',
        'Jul',
        'Agu',
        'Sep',
        'Okt',
        'Nov',
        'Des'
      ];
      final day = days[dt.weekday - 1];
      final month = months[dt.month];
      final hour = dt.hour.toString().padLeft(2, '0');
      final minute = dt.minute.toString().padLeft(2, '0');
      return '$day, ${dt.day} $month ${dt.year} • $hour:$minute';
    } catch (_) {
      return isoString;
    }
  }

  /// Format: "13 Jun 2025"
  static String formatDate(String isoString) {
    try {
      final dt = DateTime.parse(isoString).toLocal();
      const months = [
        '',
        'Jan',
        'Feb',
        'Mar',
        'Apr',
        'Mei',
        'Jun',
        'Jul',
        'Agu',
        'Sep',
        'Okt',
        'Nov',
        'Des'
      ];
      return '${dt.day} ${months[dt.month]} ${dt.year}';
    } catch (_) {
      return isoString;
    }
  }

  static String nowIso() => DateTime.now().toIso8601String();
}
