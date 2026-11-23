/// A single row in the Bills list. Mirrors one entry of the `bills` array in
/// the original `src/App.tsx`.
class Bill {
  const Bill({
    required this.name,
    required this.item,
    required this.amount,
    required this.date,
    required this.kind,
    required this.avatar,
  });

  final String name;
  final String item;
  final String amount;
  final String date;

  /// One of: overdue | today | soon | upcoming. Drives the status pill color.
  final String kind;

  /// Avatar tone index (0..3).
  final int avatar;
}
