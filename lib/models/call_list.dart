class CallList {
  final String id;
  final String name;
  final int total;
  final int pending;
  final int done;
  final int scheduled;

  CallList({
    required this.id,
    required this.name,
    required this.total,
    required this.pending,
    required this.done,
    required this.scheduled,
  });

  // A factory constructor for creating a new CallList instance from a map.
  factory CallList.fromJson(Map<String, dynamic> json) {
    return CallList(
      id: json['id'] ?? '',
      name: json['name'] ?? 'Unnamed List',
      total: json['total'] ?? 0,
      pending: json['pending'] ?? 0,
      done: json['done'] ?? 0,
      scheduled: json['scheduled'] ?? 0,
    );
  }
}