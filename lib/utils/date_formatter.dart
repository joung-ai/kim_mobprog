const List<String> _months = [
  'January', 'February', 'March', 'April', 'May', 'June',
  'July', 'August', 'September', 'October', 'November', 'December',
];

String _plural(int value, String unit) =>
    '$value $unit${value == 1 ? '' : 's'} ago';

/// Turns a date into text like "2 hours ago", "Yesterday" or "November 28".
String formatDate(DateTime date) {
  final now = DateTime.now();
  final diff = now.difference(date);

  if (diff.inMinutes < 1) return 'Just now';
  if (diff.inMinutes < 60) return _plural(diff.inMinutes, 'minute');
  if (diff.inHours < 24) return _plural(diff.inHours, 'hour');
  if (diff.inDays == 1) return 'Yesterday';
  if (diff.inDays < 7) return _plural(diff.inDays, 'day');

  final text = '${_months[date.month - 1]} ${date.day}';
  return date.year == now.year ? text : '$text, ${date.year}';
}
