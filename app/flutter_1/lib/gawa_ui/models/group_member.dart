/// A member row on the Group screen. Mirrors the inline `[name,status,tone,share]`
/// tuples in the original `src/App.tsx` Group component.
class GroupMember {
  const GroupMember({
    required this.name,
    required this.status,
    required this.tone,
    required this.share,
  });

  final String name;

  /// e.g. "You", "Owner", "Paid", "Pending invite".
  final String status;

  /// Avatar tone index (0..3).
  final int tone;

  /// Share amount, or "—".
  final String share;
}
