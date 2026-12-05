/// Convierte una fecha en un texto corto como "hace 5 min" o "hace 2 días".
String timeAgo(DateTime date, {DateTime? now}) {
  final diff = (now ?? DateTime.now()).difference(date);
  if (diff.inMinutes < 1) return 'justo ahora';
  if (diff.inMinutes < 60) return 'hace ${diff.inMinutes} min';
  if (diff.inHours < 24) return 'hace ${diff.inHours} h';
  final days = diff.inDays;
  return days == 1 ? 'hace 1 día' : 'hace $days días';
}
