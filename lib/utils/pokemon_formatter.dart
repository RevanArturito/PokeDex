abstract final class PokemonFormatter {
  static String displayName(String name) {
    if (name == 'hp') return 'HP';

    return name
        .split('-')
        .where((part) => part.isNotEmpty)
        .map((part) => '${part[0].toUpperCase()}${part.substring(1)}')
        .join(' ');
  }

  static String number(int id) => '#${id.toString().padLeft(3, '0')}';

  static String measurement(int? value, String unit) {
    if (value == null) return 'Tidak tersedia';

    final formatted = (value / 10).toStringAsFixed(1).replaceAll('.', ',');
    return '$formatted $unit';
  }
}
