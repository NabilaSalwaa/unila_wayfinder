import 'package:intl/intl.dart';

class DateTimeHelpers {
  static String formatDate(DateTime dateTime, {String format = 'dd/MM/yyyy'}) {
    return DateFormat(format).format(dateTime);
  }

  static String formatTime(DateTime dateTime, {String format = 'HH:mm'}) {
    return DateFormat(format).format(dateTime);
  }

  static String formatDateTime(DateTime dateTime, {String format = 'dd/MM/yyyy HH:mm'}) {
    return DateFormat(format).format(dateTime);
  }

  static String timeAgo(DateTime dateTime) {
    final now = DateTime.now();
    final difference = now.difference(dateTime);

    if (difference.inDays > 0) {
      return '${difference.inDays} hari lalu';
    } else if (difference.inHours > 0) {
      return '${difference.inHours} jam lalu';
    } else if (difference.inMinutes > 0) {
      return '${difference.inMinutes} menit lalu';
    } else {
      return 'Baru saja';
    }
  }
}

class NumberHelpers {
  static String formatDistance(double meters) {
    if (meters < 1000) {
      return '${meters.toStringAsFixed(0)} m';
    } else {
      return '${(meters / 1000).toStringAsFixed(2)} km';
    }
  }

  static String formatDuration(int seconds) {
    final hours = seconds ~/ 3600;
    final minutes = (seconds % 3600) ~/ 60;
    final secs = seconds % 60;

    if (hours > 0) {
      return '${hours}j ${minutes}m ${secs}s';
    } else if (minutes > 0) {
      return '${minutes}m ${secs}s';
    } else {
      return '${secs}s';
    }
  }

  static String formatCurrency(double amount) {
    return 'Rp${amount.toStringAsFixed(0).replaceAllMapped(RegExp(r'\B(?=(\d{3})+(?!\d))'), (match) => ',')}';
  }

  static String formatPercentage(double value, {int decimals = 2}) {
    return '${(value * 100).toStringAsFixed(decimals)}%';
  }
}

class StringHelpers {
  static String capitalize(String text) {
    if (text.isEmpty) return text;
    return text[0].toUpperCase() + text.substring(1);
  }

  static String capitalizeWords(String text) {
    return text
        .split(' ')
        .map((word) => capitalize(word))
        .join(' ');
  }

  static bool isValidUrl(String url) {
    try {
      Uri.parse(url);
      return true;
    } catch (e) {
      return false;
    }
  }

  static String truncate(String text, {int length = 20, String ellipsis = '...'}) {
    if (text.length <= length) return text;
    return '${text.substring(0, length)}$ellipsis';
  }
}

class LocationHelpers {
  static String getCardinalDirection(double heading) {
    const directions = [
      'Utara',
      'Utara Timur Laut',
      'Timur Laut',
      'Timur Barat Laut',
      'Timur',
      'Timur Tenggara',
      'Tenggara',
      'Selatan Tenggara',
      'Selatan',
      'Selatan Barat Daya',
      'Barat Daya',
      'Barat Selatan Barat Daya',
      'Barat',
      'Barat Barat Laut',
      'Barat Laut',
      'Utara Barat Laut',
      'Utara',
    ];

    final index = ((heading + 11.25) / 22.5).toInt() % 16;
    return directions[index];
  }

  static String getShortCardinalDirection(double heading) {
    final directions = ['U', 'UTL', 'TL', 'TBL', 'T', 'TTG', 'TG', 'STG', 'S', 'SBD', 'BD', 'BSB', 'B', 'BBL', 'BL', 'UBL'];
    final index = ((heading + 11.25) / 22.5).toInt() % 16;
    return directions[index];
  }

  static String calculateDistanceText(double distanceKm) {
    if (distanceKm < 0.001) {
      return 'Di sini';
    } else if (distanceKm < 1) {
      return '${(distanceKm * 1000).toStringAsFixed(0)} m';
    } else {
      return '${distanceKm.toStringAsFixed(2)} km';
    }
  }

  static String calculateETAText(double distanceKm, {double avgSpeed = 1.4}) {
    final timeMinutes = (distanceKm / avgSpeed * 60).toInt();

    if (timeMinutes < 1) {
      return 'Segera tiba';
    } else if (timeMinutes < 60) {
      return '~$timeMinutes menit';
    } else {
      final hours = timeMinutes ~/ 60;
      final mins = timeMinutes % 60;
      return '~${hours}j ${mins}m';
    }
  }
}

class ColorHelpers {
  static int hexToInt(String hexColor) {
    hexColor = hexColor.replaceAll('#', '');
    if (hexColor.length == 6) {
      hexColor = 'FF$hexColor';
    }
    return int.parse(hexColor, radix: 16);
  }

  static String intToHex(int color) {
    return '#${color.toRadixString(16).padLeft(8, '0').toUpperCase()}';
  }
}
